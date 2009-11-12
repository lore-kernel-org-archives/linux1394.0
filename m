Date: Thu, 12 Nov 2009 17:47:45 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] allow setting of adapter quirks at module load time
Message-ID: <20091112224745.GB3473@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When attempting to debug an odd issue on some questionable hardware, I
wrote this patch to allow me to disable dual buffering on ISO
reception at module load time.  It might be useful to someone else
someday.  As an added bonus, it also allows the bus reset packet quirk
to be manually enabled as well.

Note that quirks as implemented here apply to all all the firewire
adapters in a system, which might matter if someone were using this
for anything other than debugging.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>


 ohci.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- fedora-12/drivers/firewire/ohci.c.orig	2009-09-09 18:13:59.000000000 -0400
+++ fedora-12/drivers/firewire/ohci.c	2009-11-12 17:43:11.000000000 -0500
@@ -249,6 +249,17 @@ static inline struct fw_ohci *fw_ohci(st
 
 static char ohci_driver_name[] = KBUILD_MODNAME;
 
+#define OHCI_PARAM_QUIRK_DISABLE_DUAL_BUFFER	1
+#define OHCI_PARAM_QUIRK_BUS_RESET	2
+
+static int param_quirks;
+module_param_named(quirks, param_quirks, int, 0644);
+MODULE_PARM_DESC(quirks, "Hardware based quirks"
+	", Disable Dual Buffer = "	__stringify(OHCI_PARAM_QUIRK_DISABLE_DUAL_BUFFER)
+	", Enable bus reeset quirk = "		__stringify(OHCI_PARAM_QUIRK_BUS_RESET)
+	", or a combination, or all = -1)");
+
+
 #ifdef CONFIG_FIREWIRE_OHCI_DEBUG
 
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -2426,6 +2437,9 @@ static int __devinit pci_probe(struct pc
 	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	ohci->use_dualbuffer = version >= OHCI_VERSION_1_1;
 
+	if (param_quirks&OHCI_PARAM_QUIRK_DISABLE_DUAL_BUFFER)
+		ohci->use_dualbuffer = false;
+
 	/* dual-buffer mode is broken if more than one IR context is active */
 	if (dev->vendor == PCI_VENDOR_ID_AGERE &&
 	    dev->device == PCI_DEVICE_ID_AGERE_FW643)
@@ -2449,6 +2463,8 @@ static int __devinit pci_probe(struct pc
 			     dev->device == PCI_DEVICE_ID_APPLE_UNI_N_FW;
 #endif
 	ohci->bus_reset_packet_quirk = dev->vendor == PCI_VENDOR_ID_TI;
+	if (param_quirks&OHCI_PARAM_QUIRK_BUS_RESET)
+		ohci->bus_reset_packet_quirk = 1;
 
 	ar_context_init(&ohci->ar_request_ctx, ohci,
 			OHCI1394_AsReqRcvContextControlSet);



