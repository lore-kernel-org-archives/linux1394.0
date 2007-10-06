From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 7/7] firewire: add a basic VHCI driver.
Date: Sat, 06 Oct 2007 22:23:57 +0200
Message-ID: <20071006202357.29219.96001.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

This is an early version, in which bus initialisation and asynchronous
transfers start to work.  It goes to the point where gscanbus can query
the nodes for enough information to show the topology graph.

Number of nodes and bus topology is currently hardcoded, with a limit of 1
self-idpacket per node (1394-1995), and only one instance of the driver can
be loaded at the same time (iow. only a single virtual bus can be simulated).

Isochronous is not supported at all, PHY register and many CSR registered
are not emulated yet.

Other limitations are documented at the top of fw-vhci.c.
---

 drivers/firewire/Kconfig          |    6 
 drivers/firewire/Makefile         |    2 
 drivers/firewire/fw-transaction.h |    1 
 drivers/firewire/fw-vhci.c        |  647 +++++++++++++++++++++++++++++++++++++
 4 files changed, 656 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/Kconfig b/drivers/firewire/Kconfig
index c1b3151..e378911 100644
--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -59,6 +59,12 @@ config FIREWIRE_OHCI
 	  If you also build ohci1394 of the classic stack, blacklist either
 	  ohci1394 or firewire-ohci to let hotplug load only the desired driver.
 
+config FIREWIRE_VHCI
+	tristate "Support for virtual FireWire host controller - EXPERIMENTAL"
+	depends on FIREWIRE && EXPERIMENTAL
+	help
+	  Emulate a firewire network locally.
+
 config FIREWIRE_SBP2
 	tristate "Support for storage devices (SBP-2 protocol driver)"
 	depends on FIREWIRE && SCSI && DMA
diff --git a/drivers/firewire/Makefile b/drivers/firewire/Makefile
index a7c31e9..dd2f9c4 100644
--- a/drivers/firewire/Makefile
+++ b/drivers/firewire/Makefile
@@ -5,8 +5,10 @@
 firewire-core-y += fw-card.o fw-topology.o fw-transaction.o fw-iso.o \
                    fw-device.o fw-cdev.o
 firewire-ohci-y += fw-ohci.o
+firewire-vhci-y += fw-vhci.o
 firewire-sbp2-y += fw-sbp2.o
 
 obj-$(CONFIG_FIREWIRE) += firewire-core.o
 obj-$(CONFIG_FIREWIRE_OHCI) += firewire-ohci.o
+obj-$(CONFIG_FIREWIRE_VHCI) += firewire-vhci.o
 obj-$(CONFIG_FIREWIRE_SBP2) += firewire-sbp2.o
diff --git a/drivers/firewire/fw-transaction.h b/drivers/firewire/fw-transaction.h
index fa7967b..b8bb6d0 100644
--- a/drivers/firewire/fw-transaction.h
+++ b/drivers/firewire/fw-transaction.h
@@ -78,6 +78,7 @@
 #define CSR_TOPOLOGY_MAP_END		0x1400
 #define CSR_SPEED_MAP			0x2000
 #define CSR_SPEED_MAP_END		0x3000
+#define CSR_REGISTER_END		0x10000
 
 #define fw_notify(s, args...) printk(KERN_NOTICE KBUILD_MODNAME ": " s, ## args)
 #define fw_error(s, args...) printk(KERN_ERR KBUILD_MODNAME ": " s, ## args)
diff --git a/drivers/firewire/fw-vhci.c b/drivers/firewire/fw-vhci.c
new file mode 100644
index 0000000..53fb8e2
--- /dev/null
+++ b/drivers/firewire/fw-vhci.c
@@ -0,0 +1,647 @@
+/*
+ * Virtual 1394 Host Controller
+ *
+ * Copyright (C) 2007 Yann Dirson <ydirson@altern.org>
+ *
+ * This program is free software; you can redistribute it and/or modify
+ * it under the terms of the GNU General Public License as published by
+ * the Free Software Foundation; either version 2 of the License.
+ *
+ * This program is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ * GNU General Public License for more details.
+ *
+ * You should have received a copy of the GNU General Public License
+ * along with this program; if not, write to the Free Software Foundation,
+ * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
+ */
+
+
+/*
+ * (sort of) TODO list
+ * - check that the way we compute generation number on response packets is the One Right Way
+ * - find out why fw-core registers one device for each couple of nodes (we don't want
+ *   a dev for *remote* nodes, do we ?)
+ * - fix occasional UML lockups on rmmod (locking issues ?  maybe fixed already ?)
+ * - proper locking
+ * - check that ARM-register and friends are working
+ * - cleaner bus init handling
+ *  - not resetting bus on initial configrom update before end of init phase ?
+ *  - only exhibit selfids for "present" cards ? (iow, plug cards one after the other, with
+ *    varying node id's)
+ * - proper bus-manager behaviour
+ * - PHY registers
+ * - missing CSR regs (speed map, etc)
+ * - arbitrary bus topology at load-time
+ * - support more than 1 self-id quadlet per node
+ * - minimal answer to cycle/bus counter queries
+ * - isochronous support
+ * - factorize defines with fw-ohci and fw-transaction
+ * - support for loading several instances (conflict over "fw_vhci0" kobject name)
+ *
+ * - bridging several instances
+ *  - locally
+ *  - through network link
+ *  - with real bus
+ *
+ * - better simulation of self-identification, necessary for handling
+ *   apps requesting their node to be root
+ *
+ * - grep for other FIXME's
+ */
+
+#define DEBUG
+
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+
+#include "fw-transaction.h"
+
+#define VHCI_MAX_RECEIVE 0xa			  /* 2048 */
+// FIXME: find meaningful values
+#define VHCI_LINK_SPEED 7			  /* max of 3bit ? */
+#define VHCI_GUID 0x0DA0BEEF0150DEADll
+
+#define pk_debug(fmt, args...) dev_dbg(&vhci_bus_dev, fmt, ## args)
+
+struct fw_vhci {
+	struct fw_card card;
+	int present;
+	int node_id;
+	u32* config_rom;
+	int config_rom_size;
+	struct {
+		// registers for IRM node
+		u32 bus_manager_id;
+		u32 bandwidth_available;
+		u32 channels_available_hi;
+		u32 channels_available_lo;
+		// bus_time and cycle_time
+		u32 second_count;
+		u16 cycle_count;
+		u16 cycle_offset;
+	} csr;
+
+	/*
+	 * Spinlock for accessing fw_vhci data.
+	 */
+	spinlock_t lock;
+};
+
+#define SELFID_ZERO(id,link,gap_cnt,spd,delay,contender,pwr,p0,p1,p2,i,more) \
+	(0x80000000 | ((id) << 24) | ((link) << 22) | ((gap_cnt) << 16) | \
+	 ((spd) << 14) | ((delay) << 12) | ((contender) << 11) | ((pwr) << 8) | \
+	 ((p0) << 6) | ((p1) << 4) | ((p2) << 2) | ((i) << 1) | (more))
+#define GAPCNT_TOPOCHANGE 0x3f
+#define GAPCNT_NOTOPOCHANGE 0
+
+#define VHCI_DEFAULT_NNODES 4
+
+#define nb_selfids VHCI_DEFAULT_NNODES
+
+static struct {
+	char driver_name[sizeof(KBUILD_MODNAME)];
+	int generation;				  /* FIXME: which type ? */
+
+	// the virtual nodes plugged on this bus
+	unsigned num_nodes;
+	struct fw_vhci devs[VHCI_DEFAULT_NNODES];
+
+	unsigned num_selfids;
+	u32 selfids[nb_selfids];
+
+	unsigned topomap_size;
+	u32 *topomap;
+
+	/*
+	 * Spinlock for accessing fw_vhci data.
+	 */
+	spinlock_t lock;
+} vhci_bus = {
+	.driver_name = KBUILD_MODNAME,
+	.generation = 0,
+	.num_nodes = VHCI_DEFAULT_NNODES,
+
+	.num_selfids = nb_selfids,
+	.selfids = {
+		  SELFID_ZERO(0,1,GAPCNT_TOPOCHANGE,SCODE_400,0,0,0,SELFID_PORT_PARENT,SELFID_PORT_NCONN,SELFID_PORT_NONE,0,0),
+		  SELFID_ZERO(1,1,GAPCNT_TOPOCHANGE,SCODE_400,0,0,0,SELFID_PORT_PARENT,SELFID_PORT_CHILD,SELFID_PORT_NONE,0,0),
+		  SELFID_ZERO(2,1,GAPCNT_TOPOCHANGE,SCODE_400,0,0,0,SELFID_PORT_PARENT,SELFID_PORT_NONE,SELFID_PORT_NONE,0,0),
+		  SELFID_ZERO(3,1,GAPCNT_TOPOCHANGE,SCODE_400,0,0,0,SELFID_PORT_CHILD,SELFID_PORT_CHILD,SELFID_PORT_NCONN,0,0),
+	  },
+
+	.topomap_size = 0,
+	.topomap = NULL,
+};
+
+static void vhci_send_response(struct fw_card *card, struct fw_packet *packet);
+
+static void vhci_bus_release(struct device* dev)
+{
+	// nothing to do ?
+}
+
+static struct device vhci_bus_dev = {
+	.bus_id = "fw-vhci0",			  /* FIXME: multi-bus */
+	.release = vhci_bus_release,
+};
+
+
+static inline struct fw_vhci *fw_vhci(struct fw_card *card)
+{
+	return container_of(card, struct fw_vhci, card);
+}
+
+static inline int is_root(struct fw_vhci *vhci)
+{
+	return ((vhci->node_id & 0x3f) == vhci_bus.num_nodes - 1);
+}
+
+static void
+vhci_do_bus_reset(struct fw_card *card)
+{
+	unsigned i;
+	unsigned long flags;
+
+	fw_core_initiate_bus_reset(card, 1);
+
+	spin_lock_irqsave(&vhci_bus.lock, flags);
+
+	// assign IDs to nodes
+	for (i=0; i<vhci_bus.num_nodes; i++) {
+		vhci_bus.devs[i].node_id = LOCAL_BUS | i;
+		vhci_bus.devs[i].csr.bus_manager_id = 0x3f;
+	}
+
+	// fill topomap
+	if (vhci_bus.topomap)
+		kfree (vhci_bus.topomap);
+	vhci_bus.topomap_size = 4 * (3 + vhci_bus.num_selfids);
+	vhci_bus.topomap = kmalloc(vhci_bus.topomap_size, GFP_KERNEL);
+	if (vhci_bus.topomap) {
+		vhci_bus.topomap[1] = cpu_to_be32(vhci_bus.generation);
+		vhci_bus.topomap[2] = cpu_to_be32((vhci_bus.num_nodes << 16) | vhci_bus.num_selfids);
+		for (i=0; i<vhci_bus.num_selfids; i++)
+			vhci_bus.topomap[3+i] = cpu_to_be32(vhci_bus.selfids[i]);
+		// FIXME: compute CRC ?
+		vhci_bus.topomap[0] = cpu_to_be32((2 + vhci_bus.num_selfids) << 16 | 0);
+	} else {
+		fw_error ("could not allocate memory for topomap.\n");
+		vhci_bus.topomap_size = 0;
+		// pass though - I don't see anything safer to do here
+	}
+
+#ifdef DEBUG
+	dev_dbg (&vhci_bus_dev, "selfids:");
+	for (i=0; i<vhci_bus.num_selfids; i++)
+		printk(" 0x%08x", vhci_bus.selfids[i]);
+	printk("\n");
+#endif
+
+	vhci_bus.generation++;
+	pk_debug ("bus generation now %d\n", vhci_bus.generation);
+	spin_unlock_irqrestore(&vhci_bus.lock, flags);
+
+	for (i=0; i<vhci_bus.num_nodes; i++)
+		if (vhci_bus.devs[i].present) {
+			pk_debug("calling fw_core_handle_bus_reset for card %d (node %04x)\n",
+				 i, vhci_bus.devs[i].node_id);
+			fw_core_handle_bus_reset(&vhci_bus.devs[i].card,
+						 vhci_bus.devs[i].node_id,
+						 vhci_bus.generation,
+						 vhci_bus.num_selfids, vhci_bus.selfids);
+		} else
+			pk_debug("do_bus_reset skipping non-present card %d\n", i);
+}
+
+static int
+vhci_set_config_rom(struct fw_card *card, u32 *config_rom, size_t length)
+{
+	unsigned long flags;
+	struct fw_vhci *vhci = fw_vhci(card);
+
+#if 0
+	int i, len, base;
+	fw_notify(" raw config_rom data:");
+	for (i = 0; i < length; i++)
+		printk(" %08x", config_rom[i]);
+	printk("\n");
+
+	fw_notify(" bus info:");
+	printk(" %08x", config_rom[0]);
+	printk("%s%s%s%s",
+	       (config_rom[2]&(1<<15)) ? " irmc":"",
+	       (config_rom[2]&(1<<14)) ? " cmc":"",
+	       (config_rom[2]&(1<<13)) ? " isc":"",
+	       (config_rom[2]&(1<<12)) ? " bmc":"");
+	printk(" clk_acc=%u max_rec=%u",
+	       (config_rom[2]>>16) & 0xff,
+	       (config_rom[2]>>12) & 0x0f);
+	printk(" guid=0x%08x%08x\n",
+	       config_rom[3], config_rom[4]);
+
+	base = 5;
+	do {
+		fw_notify("directory:");
+		len = config_rom[base++] >> 16;
+		for (i = 0; i < len; i++) {
+			printk(" %u/%02x/%06x",
+			       (config_rom[base+i] >> 30),
+			       (config_rom[base+i] >> 24) & 0x3f,
+			       config_rom[base+i] & 0xffffff);
+		}
+		printk ("\n");
+		base += len;
+	} while (base < length);
+
+	fw_notify("remaining config_rom data:");
+	for (i = base; i < length; i++)
+		printk(" %08x", config_rom[i]);
+	printk("\n");
+#endif
+
+	pk_debug("vhci_set_config_rom\n");
+
+	spin_lock_irqsave(&vhci->lock, flags);
+
+	if (vhci->config_rom)
+		kfree(vhci->config_rom);
+	vhci->config_rom_size = 4*length;
+	vhci->config_rom = kmalloc (vhci->config_rom_size, GFP_KERNEL);
+	if (vhci->config_rom == NULL)
+		return -ENOMEM;
+	fw_memcpy_to_be32(vhci->config_rom, config_rom,
+			  vhci->config_rom_size);
+
+	spin_unlock_irqrestore(&vhci->lock, flags);
+
+	/*
+	 * Now initiate a bus reset to have the changes take
+	 * effect.
+	 */
+	vhci_do_bus_reset(card);
+
+	return 0;
+}
+
+static int vhci_enable(struct fw_card *card, u32 *config_rom, size_t length)
+{
+	pk_debug("vhci_enable\n");
+	fw_vhci(card)->present = 1;
+
+	/* Update config rom (and reset the bus). */
+	vhci_set_config_rom(card, config_rom, length);
+
+	return 0;
+}
+
+static int
+vhci_update_phy_reg(struct fw_card *card, int addr,
+		    int clear_bits, int set_bits)
+{
+	// FIXME
+	pk_debug("vhci_update_phy_reg @0x%08x: clear 0x%08x, set 0x%08x\n",
+		 addr, clear_bits, set_bits);
+	return 0;
+}
+
+// FIXME: generic defines !
+#define HEADER_GET_DESTINATION(q)	(((q) >> 16) & 0xffff)
+#define HEADER_GET_SOURCE(q)		(((q) >> 16) & 0xffff)
+#define HEADER_GET_TCODE(q)		(((q) >> 4) & 0x0f)
+#define HEADER_GET_OFFSET_HIGH(q)	(((q) >> 0) & 0xffff)
+#define HEADER_GET_DATA_LENGTH(q)	(((q) >> 16) & 0xffff)
+#define HEADER_GET_EXTENDED_TCODE(q)	(((q) >> 0) & 0xffff)
+
+static void
+handle_configrom_request(struct fw_vhci *vhci, struct fw_packet *packet, u32 csr)
+{
+	struct fw_packet response;
+	int tcode, length, i;
+	unsigned long flags;
+
+	//pk_debug("vhci handle_configrom_request CSR=0x%04x\n", csr);
+
+	tcode = HEADER_GET_TCODE(packet->header[0]);
+	if (TCODE_IS_BLOCK_PACKET(tcode))
+		length = HEADER_GET_DATA_LENGTH(packet->header[3]);
+	else
+		length = 4;
+
+	i = csr - CSR_CONFIG_ROM;
+	if (i + length > vhci->config_rom_size) {
+		fw_notify("config-rom read requested %d-bytes block out of config rom\n",
+			length);
+		fw_fill_response(&response, packet->header,
+				 RCODE_ADDRESS_ERROR, NULL, 0);
+	} else if (!TCODE_IS_READ_REQUEST(tcode)) {
+		fw_notify("config-rom request not a read: tcode=%x\n", tcode);
+		fw_fill_response(&response, packet->header,
+				 RCODE_TYPE_ERROR, NULL, 0);
+	} else {
+		spin_lock_irqsave(&vhci->lock, flags);
+		fw_fill_response(&response, packet->header, RCODE_COMPLETE,
+				 (void *) vhci->config_rom + i, length);
+		spin_unlock_irqrestore(&vhci->lock, flags);
+	}
+
+	response.generation = vhci_bus.generation;
+	vhci_send_response(&vhci->card, &response);
+}
+
+static void
+handle_misc_csr_request(struct fw_vhci *vhci, struct fw_packet *packet, u32 csr)
+{
+	struct fw_packet response;
+	int tcode, length, ext_tcode;
+	__be32 *payload, lock_old;
+	u32 lock_arg, lock_data, *regptr, tmpreg;
+
+	//pk_debug("vhci handle_misc_csr_request CSR=0x%04x\n", csr);
+
+	tcode = HEADER_GET_TCODE(packet->header[0]);
+	length = HEADER_GET_DATA_LENGTH(packet->header[3]);
+	payload = packet->payload;
+	ext_tcode = HEADER_GET_EXTENDED_TCODE(packet->header[3]);
+
+	if (tcode == TCODE_LOCK_REQUEST &&
+	    ext_tcode == EXTCODE_COMPARE_SWAP && length == 8) {
+		lock_arg = be32_to_cpu(payload[0]);
+		lock_data = be32_to_cpu(payload[1]);
+	} else if (tcode == TCODE_READ_QUADLET_REQUEST) {
+		// nothing special
+	} else {
+		fw_error("vhci handle_misc_csr_request: unsupported reg 0x%04x\n", csr);
+		fw_fill_response(&response, packet->header,
+				 RCODE_TYPE_ERROR, NULL, 0);
+		goto out;
+	}
+
+	switch (csr) {
+	case CSR_CYCLE_TIME:
+		tmpreg = ((vhci->csr.second_count & 0x7f) << 25) |
+			(vhci->csr.cycle_count & 0x1fff) << 12 |
+			(vhci->csr.cycle_count & 0xfff);
+		regptr = &tmpreg;
+		break;
+	case CSR_BUS_TIME:
+		regptr = &vhci->csr.second_count;
+		break;
+	case CSR_BUS_MANAGER_ID:
+		regptr = &vhci->csr.bus_manager_id;
+		break;
+	case CSR_BANDWIDTH_AVAILABLE:
+		regptr = &vhci->csr.bandwidth_available;
+		break;
+	case CSR_CHANNELS_AVAILABLE_HI:
+		regptr = &vhci->csr.channels_available_hi;
+		break;
+	case CSR_CHANNELS_AVAILABLE_LO:
+		regptr = &vhci->csr.channels_available_lo;
+		break;
+	default:
+		fw_error ("handle_misc_csr_request: unsupported csr reg 0x%04x\n", csr);
+		fw_fill_response(&response, packet->header,
+				 RCODE_TYPE_ERROR, NULL, 0);
+		goto out;
+	}
+
+	lock_old = cpu_to_be32(*regptr);
+	if (tcode == TCODE_LOCK_REQUEST) {
+		if (*regptr == lock_arg) {
+			*regptr = lock_data;
+			if (csr == CSR_CYCLE_TIME) {
+				// FIXME ?
+				fw_error ("attempt to COMPARE_SWAP CSR_CYCLE_TIME\n");
+			}
+		} else
+			// FIXME: anything to do ?
+			fw_notify ("COMPARE_SWAP arg did not match (wanted 0x%08x, is 08x%08x.\n", lock_arg, *regptr);
+	}
+
+	fw_fill_response(&response, packet->header,
+			 RCODE_COMPLETE, &lock_old, sizeof(lock_old));
+out:
+	response.generation = vhci_bus.generation;
+	vhci_send_response(&vhci->card, &response);
+}
+
+static void
+handle_topomap_request(struct fw_vhci *vhci, struct fw_packet *packet, u32 csr)
+{
+	struct fw_packet response;
+	int tcode, length, offset;
+	unsigned long flags;
+
+	tcode = HEADER_GET_TCODE(packet->header[0]);
+	if (TCODE_IS_BLOCK_PACKET(tcode))
+		length = HEADER_GET_DATA_LENGTH(packet->header[3]);
+	else
+		length = 4;
+
+	offset = csr - CSR_TOPOLOGY_MAP;
+	//pk_debug("vhci handle_topomap_request offset 0x%x\n", offset);
+
+	if (offset + length > vhci_bus.topomap_size) {
+		fw_notify("topomap read requested out of range block %d-%d\n",
+			  offset, offset + length);
+		fw_fill_response(&response, packet->header,
+				 RCODE_ADDRESS_ERROR, NULL, 0);
+	} else if (!TCODE_IS_READ_REQUEST(tcode)) {
+		fw_notify("config-rom request not a read: tcode=%x\n", tcode);
+		fw_fill_response(&response, packet->header,
+				 RCODE_TYPE_ERROR, NULL, 0);
+	} else {
+		spin_lock_irqsave(&vhci->lock, flags);
+		fw_fill_response(&response, packet->header, RCODE_COMPLETE,
+				 (void *) vhci_bus.topomap + offset, length);
+		spin_unlock_irqrestore(&vhci->lock, flags);
+	}
+
+	response.generation = vhci_bus.generation;
+	vhci_send_response(&vhci->card, &response);
+}
+
+static void
+handle_csr_request(struct fw_vhci *vhci, struct fw_packet *packet)
+{
+	u64 offset;
+	u32 csr;
+
+	offset =
+		((unsigned long long)
+		 HEADER_GET_OFFSET_HIGH(packet->header[1]) << 32) |
+		packet->header[2];
+	if (offset & 3) {
+		fw_notify("ignoring non-aligned access @0x%016llx", offset);
+		return;
+	}
+
+	csr = offset - CSR_REGISTER_BASE;
+	//dev_dbg (&vhci_bus_dev, "csr request to 0x%04x\n", csr);
+
+	/* Handle config rom reads. */
+	if (csr >= CSR_CONFIG_ROM && csr < CSR_CONFIG_ROM_END)
+		handle_configrom_request(vhci, packet, csr);
+	else if (csr >= CSR_TOPOLOGY_MAP && csr < CSR_TOPOLOGY_MAP_END)
+		handle_topomap_request(vhci, packet, csr);
+	else
+		handle_misc_csr_request(vhci, packet, csr);
+}
+
+/*
+ * Sending a packet directly causes its reception by all other
+ * cards on the virtual 1394 bus.
+ */
+
+static void vhci_send_request(struct fw_card *card, struct fw_packet *packet)
+{
+	int i;
+	u64 offset;
+
+	pk_debug("vhci_send_request %04x/%04x->%04x:%04x%08x tcode=%X\n",
+		 card->node_id, HEADER_GET_SOURCE(packet->header[1]),
+		 HEADER_GET_DESTINATION(packet->header[0]),
+		 HEADER_GET_OFFSET_HIGH(packet->header[1]), packet->header[2],
+		 HEADER_GET_TCODE(packet->header[0]));
+
+	if (vhci_bus.generation != packet->generation) {
+		fw_error ("bus generation mismatch - %d(packet)!=%d(bus) - not sending packet.\n",
+			  packet->generation, vhci_bus.generation);
+		return;
+	}
+
+	offset = ((unsigned long long)
+		  HEADER_GET_OFFSET_HIGH(packet->header[1]) << 32) |
+		packet->header[2];
+
+	for (i=0; i<vhci_bus.num_nodes; i++)
+		if ((HEADER_GET_DESTINATION(packet->header[0]) & 0x3f) == 0x3f ||
+		    vhci_bus.devs[i].node_id == HEADER_GET_DESTINATION(packet->header[0])) {
+			if (vhci_bus.devs[i].present) {
+				if (offset >= CSR_REGISTER_BASE &&
+				    offset < CSR_REGISTER_BASE + CSR_REGISTER_END) {
+					handle_csr_request(&vhci_bus.devs[i], packet);
+				} else
+					fw_core_handle_request(&vhci_bus.devs[i].card, packet);
+			} else
+				pk_debug("send_request skipping non-present card %d\n", i);
+		}
+}
+
+static void vhci_send_response(struct fw_card *card, struct fw_packet *packet)
+{
+	int i;
+
+	pk_debug("vhci_send_response\n");
+
+	if (vhci_bus.generation != packet->generation) {
+		fw_error ("bus generation mismatch - %d(packet)!=%d(bus) - not sending response.\n",
+			  packet->generation, vhci_bus.generation);
+		return;
+	}
+
+	for (i=0; i<vhci_bus.num_nodes; i++)
+		if ((HEADER_GET_DESTINATION(packet->header[0]) & 0x3f) == 0x3f ||
+		    vhci_bus.devs[i].node_id == HEADER_GET_DESTINATION(packet->header[0])) {
+			if (vhci_bus.devs[i].present)
+				fw_core_handle_response(&vhci_bus.devs[i].card, packet);
+			else
+				fw_error("attempting to send response to non-present card %d\n", i);
+		}
+}
+
+static int vhci_cancel_packet(struct fw_card *card, struct fw_packet *packet)
+{
+	pk_debug("vhci_cancel_packet\n");
+	// packets are supposed instantly sent
+	return -ENOENT;
+}
+
+static int vhci_enable_phys_dma(struct fw_card *card,
+				int node_id, int generation)
+{
+	pk_debug("vhci_enable_phys_dma\n");
+	// we don't need that
+	return -ENODEV;
+}
+
+static u64 vhci_get_bus_time(struct fw_card *card)
+{
+	pk_debug("vhci_get_bus_time\n");
+	return fw_vhci(card)->csr.second_count;
+}
+
+static const struct fw_card_driver vhci_driver = {
+	.name			= vhci_bus.driver_name,
+	.enable			= vhci_enable,
+	.update_phy_reg		= vhci_update_phy_reg,
+	.set_config_rom		= vhci_set_config_rom,
+	.send_request		= vhci_send_request,
+	.send_response		= vhci_send_response,
+	.cancel_packet		= vhci_cancel_packet,
+	.enable_phys_dma	= vhci_enable_phys_dma,
+	.get_bus_time		= vhci_get_bus_time,
+
+#if 0
+	.allocate_iso_context	= vhci_allocate_iso_context,
+	.free_iso_context	= vhci_free_iso_context,
+	.queue_iso		= vhci_queue_iso,
+	.start_iso		= vhci_start_iso,
+	.stop_iso		= vhci_stop_iso,
+#endif
+};
+
+MODULE_AUTHOR("Yann Dirson <ydirson@altern.org>");
+MODULE_DESCRIPTION("Simple Virtual IEEE1394 host controller");
+MODULE_LICENSE("GPL");
+
+
+static int __init fw_vhci_init(void)
+{
+	unsigned i;
+	int err;
+	spin_lock_init(&vhci_bus.lock);
+
+	err = device_register(&vhci_bus_dev);
+	if (err < 0) {
+		fw_error("could not register fw_vhci bus device (%d).\n", err);
+		return err;
+	}
+
+	for (i=0; i<vhci_bus.num_nodes; i++) {
+		vhci_bus.devs[i].present = 0;
+		spin_lock_init(&vhci_bus.devs[i].lock);
+		fw_card_initialize(&vhci_bus.devs[i].card, &vhci_driver,
+				   &vhci_bus_dev);
+	}
+	for (i=0; i<vhci_bus.num_nodes; i++) {
+		pk_debug("fw_vhci card %u...\n", i);
+		err = fw_card_add(&vhci_bus.devs[i].card, VHCI_MAX_RECEIVE,
+				  VHCI_LINK_SPEED, VHCI_GUID);
+		if (err < 0) {
+			fw_notify("Cancelling registration of fw_vhci card %u (error %d)...\n", i, err);
+			fw_card_put(&vhci_bus.devs[i].card);
+		}
+	}
+
+	fw_notify("Added fw-vhci device.\n");
+	return 0;
+}
+
+static void __exit fw_vhci_cleanup(void)
+{
+	unsigned i;
+	for (i=0; i<vhci_bus.num_nodes; i++)
+		if (vhci_bus.devs[i].present)
+			fw_core_remove_card(&vhci_bus.devs[i].card);
+		else
+			fw_notify("cleanup skipping non-present card %d\n", i);
+	device_unregister(&vhci_bus_dev);
+	fw_notify("Removed fw-vhci device.\n");
+}
+
+module_init(fw_vhci_init);
+module_exit(fw_vhci_cleanup);


