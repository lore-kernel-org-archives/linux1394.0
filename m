Subject: eth1394 updates
From: Mathew Spencer <mxs@adv.sonybpe.com>
Content-Type: multipart/mixed; boundary="=-E+Puv10Uvw3B5xkkZJNr"
Message-Id: <1043143462.25980.14.camel@jeckle>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 01:57:01 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

--=-E+Puv10Uvw3B5xkkZJNr
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Ok there, as promised I have attached my code for eth1394
functionality.  I have not had enough time to tidy the code as I have a
number of other commitments at present, but will come back to it again
in a couple of weeks.

If anyone is interested, there areas that I am aware need looking into
are:
1, The code will not work after a bus_reset.  This is because the
node_id's can change as a result of that reset, and the MAC addresses
stored in the network layer relate to this MAC address.  The code needs
to invalidate any nodes in the ARP tables on an node reset (and I have
been unable to work out how to do that)

2, The eth1394 code keeps a cache of other nodes capabilities and fifo
addresses.  This needs to be purged on a bus reset (the code is there,
but as yet is untested due to point 1 above not working yet).

3, The code was developed on an ARM core (ie a little endian chipset). 
The code needs a lot of tidying up to make it endian agnostic.  I have
tried to do this on the way through, but may have missed out in some
places.

4, The code needs to work with the new ISO api (Dan please?)

Apart from that, additional functionality needs to be added to allow for
multicast and broadcast of packets.  The broadcasting should be quite
straight forward as the GASP code is already in place.

I have included a patch for ohci1394 to add the configuration rom image
required, and have added also included a complete listing of the
eth1394.c and .h files as they have changed a lot since the SVN version.

Enjoy,

Mat Spencer


*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************

--=-E+Puv10Uvw3B5xkkZJNr
Content-Disposition: attachment; filename=ieee1394.patch
Content-Type: text/x-patch; name=ieee1394.patch; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

diff -urbN /home/devel/trunk/ohci1394.c /home/devel/linux-rmk4-bprl1/drivers/ieee1394/ohci1394.c
--- /home/devel/trunk/ohci1394.c	Mon Jan  6 04:03:02 2003
+++ /home/devel/linux-2.4.19-rmk4-bprl1/drivers/ieee1394/ohci1394.c	Mon Jan 20 12:22:58 2003
@@ -3099,8 +3105,9 @@
 	cf_unit_begin(&cr, 1);
 	/* Vendor ID */
 	cf_put_keyval(&cr, 0x03, reg_read(ohci,OHCI1394_VendorID) & 0xFFFFFF);
-	cf_put_refer(&cr, 0x81, 2);		/* Textual description unit */
 	cf_put_keyval(&cr, 0x0c, 0x0083c0);	/* Node capabilities */
+	cf_put_refer(&cr, 0x81, 2);		/* Textual description unit */
+	cf_put_refer(&cr, 0xd1, 3);		/* eth1394 node*/
 	/* NOTE: Add other unit referers here, and append at bottom */
 	cf_unit_end(&cr);
 
@@ -3111,5 +3118,11 @@
 	cf_put_str(&cr, "Linux OHCI-1394");
 	cf_unit_end(&cr);
 
+	cf_unit_begin(&cr, 3);
+	cf_put_keyval(&cr, 0x12, 0x00005e);
+	cf_put_keyval(&cr, 0x13, 0x000001);
+	cf_put_keyval(&cr, 0x17, 0x7bb0cf);
+	cf_unit_end(&cr);
+
 	ohci->csr_config_rom_length = cr.data - ohci->csr_config_rom_cpu;
 }

--=-E+Puv10Uvw3B5xkkZJNr
Content-Disposition: attachment; filename=eth1394.c
Content-Type: text/x-c; name=eth1394.c; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

/*
 * eth1394.c -- Ethernet driver for Linux IEEE-1394 Subsystem
 *
 * Copyright (C) 2001 Ben Collins <bcollins@debian.org>
 *               2000 Bonin Franck <boninf@free.fr>
 *
 * Mainly based on work by Emanuel Pirker and Andreas E. Bombe
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software Foundation,
 * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

/* State of this driver:
 *
 * This driver intends to support RFC 2734, which describes a method for
 * transporting IPv4 datagrams over IEEE-1394 serial busses. This driver
 * will ultimately support that method, but currently falls short in
 * several areas. A few issues are:
 *
 *   - Does not support send/recv over Async streams using GASP
 *     packet formats, as per the RFC for ARP requests.
 *   - Does not yet support fragmented packets.
 *   - Relies on hardware address being equal to the nodeid for some things.
 *   - Does not support multicast
 *   - Hardcoded address for sending packets, instead of using discovery
 *     (ARP, see first item)
 */

#include <linux/module.h>

#include <linux/sched.h>
#include <linux/kernel.h>
#include <linux/slab.h>
#include <linux/errno.h>
#include <linux/types.h>
#include <linux/delay.h>
#include <linux/init.h>

#include <linux/netdevice.h>
#include <linux/inetdevice.h>
#include <linux/etherdevice.h>
#include <linux/if.h>
#include <linux/if_arp.h>
#include <linux/if_ether.h>
#include <linux/ip.h>
#include <linux/tcp.h>
#include <linux/skbuff.h>
#include <linux/bitops.h>
#include <asm/delay.h>
#include <asm/semaphore.h>
#include <net/arp.h>

#include "ieee1394_types.h"
#include "ieee1394_core.h"
#include "ieee1394_transactions.h"
#include "ieee1394.h"
#include "highlevel.h"
#include "eth1394.h"


/* DEBUG LEVELS:
   0 - no debugging messages
   1 - some debugging messages, but none during DMA frame transmission
   2 - lots of messages, including during DMA frame transmission
       (will cause undeflows if your machine is too slow!)
*/

#define ETH1394_DEBUG_LEVEL 0

#if ETH1394_DEBUG_LEVEL >= 2
#define irq_printk( args... ) printk( args )
#else
#define irq_printk( args... )
#endif

#if ETH1394_DEBUG_LEVEL >= 1
#define debug_printk( args... ) printk( args)
#else
#define debug_printk( args... )
#endif


#define ETH1394_PRINT_G(level, fmt, args...) \
	printk(level ETH1394_DRIVER_NAME": "fmt, ## args)

#define ETH1394_PRINT(level, dev_name, fmt, args...) \
	printk(level ETH1394_DRIVER_NAME": %s: " fmt, dev_name, ## args)

#define DEBUG(fmt, args...) \
	printk(KERN_ERR fmt, ## args)

//static char version[] __devinitdata =
//	"$Rev$ Ben Collins <bcollins@debian.org>";

/* Our ieee1394 highlevel driver */
#define ETH1394_DRIVER_NAME "eth1394"

static kmem_cache_t *packet_task_cache;
static struct hpsb_highlevel *hl_handle = NULL;

/* Card handling */
static LIST_HEAD (host_info_list);
static spinlock_t host_info_lock = SPIN_LOCK_UNLOCKED;

/* Use common.lf to determine header len */
static int hdr_type_len[] = {
	sizeof (struct eth1394_uf_hdr),
	sizeof (struct eth1394_ff_hdr),
	sizeof (struct eth1394_sf_hdr),
	sizeof (struct eth1394_sf_hdr)
};

MODULE_AUTHOR("Ben Collins (bcollins@debian.org) Mat Spencer (matthew.spencer@adv.sonybpe.com)");
MODULE_DESCRIPTION("IEEE 1394 IPv4 Driver (IPv4-over-1394 as per RFC 2734)");
MODULE_LICENSE("GPL");


static inline void flush_pci_write(struct ti_ohci *ohci)
{
	mb();
	reg_read(ohci, OHCI1394_IsochronousCycleTimer);
}

static void start_dma_receive(struct eth1394 *eth)
{
  if (eth->first_run == 1) {
    eth->first_run = 0;

    /* start DMA once all of the frames are READY */
    eth->active_rx_frame = 0;

    /* reset iso recv control register */
    reg_write(eth->ohci, eth->ohci_IsoRcvContextControlClear, 0xFFFFFFFF);
    wmb();

    /* clear bufferFill, set isochHeader and speed (0=100) */
    reg_write(eth->ohci, eth->ohci_IsoRcvContextControlSet, 0x40000000);

    /* match on all tags, listen on channel */
    printk("Start dma receive channel %d\n",eth->channel);
    reg_write(eth->ohci, eth->ohci_IsoRcvContextMatch, 0xf0000000 | eth->channel);

    /* address and first descriptor block + Z=1 */
    reg_write(eth->ohci, eth->ohci_IsoRcvCommandPtr,
	      eth->rx_frames[0]->descriptor_pool_dma | 1); /* Z=1 */
    wmb();

    /* run */
    reg_write(eth->ohci, eth->ohci_IsoRcvContextControlSet, 0x8000);
    flush_pci_write(eth->ohci);

    debug_printk("eth1394: DMA started\n");

#if ETH1394_DEBUG_LEVEL >= 2
    {
      int i;

      for(i = 0; i < 1000; ++i) {
	mdelay(1);
	if(reg_read(eth->ohci, eth->ohci_IsoRcvContextControlSet) & (1 << 10)) {
	  printk("DMA ACTIVE after %d msec\n", i);
	  break;
	}
      }
      if( reg_read(eth->ohci, eth->ohci_IsoRcvContextControlSet) &  (1 << 11) ) {
	printk("DEAD, event = %x\n",
	       reg_read(eth->ohci, eth->ohci_IsoRcvContextControlSet) & 0x1F);
      } else
	printk("RUNNING!\n");
    }
#endif
  }
  else if( reg_read(eth->ohci, eth->ohci_IsoRcvContextControlSet) &  (1 << 11) ) {
    debug_printk("DEAD, event = %x\n",
		 reg_read(eth->ohci, eth->ohci_IsoRcvContextControlSet) & 0x1F);

    /* wake */
    reg_write(eth->ohci, eth->ohci_IsoRcvContextControlSet, (1 << 12));
  }
}

/*
   receive_packets() - build the DMA program for receiving
*/

static void receive_packets(struct eth1394 *eth)
{
	struct DMA_descriptor_block *block = NULL;
	dma_addr_t block_dma = 0, first_block_dma = 0;
	u32 *last_branch_address = NULL;
	unsigned long irq_flags;
	struct frame *f = NULL;
	int j;

	spin_lock_irqsave(&eth->spinlock, irq_flags);

	for (j = 0; j < eth->n_frames; j++) {

		/* connect frames */
		if (j > 0 && f != NULL && f->frame_end_branch != NULL)
			*(f->frame_end_branch) = cpu_to_le32(eth->rx_frames[j]->descriptor_pool_dma | 1); /* set Z=1 */

		f = eth->rx_frames[j];

		/* locate a descriptor block and packet from the buffer */
		block = &(f->descriptor_pool[0]);
		block_dma = ((unsigned long) block - (unsigned long) f->descriptor_pool) + f->descriptor_pool_dma;

		if(j==0)
		  first_block_dma = block_dma;

		/* setup DMA descriptor block */
		fill_input_last( &(block->u.in.il), 1, f->data_size, f->data_dma);

		/* link descriptors */
		last_branch_address = f->frame_end_branch;

		if (last_branch_address != NULL)
		  *(last_branch_address) = cpu_to_le32(block_dma | 1); /* set Z=1 */

		f->frame_end_branch = &(block->u.in.il.q[2]);

		// set the last branch address to the first block (make the dma program loop)
		if(j==eth->n_frames-1)
		  *f->frame_end_branch = cpu_to_le32(first_block_dma | 1); /* set Z=1 */

	} /* next j */

	spin_unlock_irqrestore(&eth->spinlock, irq_flags);
}

/*** FRAME METHODS *********************************************************/

static void frame_reset(struct frame *f)
{
	f->state = FRAME_CLEAR;
	f->done = 0;
	f->frame_end_branch = NULL;
}

static void frame_delete(struct frame *f)
{
  if(f->header_pool)
	pci_free_consistent(f->eth->ohci->dev, PAGE_SIZE, f->header_pool, f->header_pool_dma);
  if(f->descriptor_pool)
	pci_free_consistent(f->eth->ohci->dev, f->descriptor_pool_size, f->descriptor_pool, f->descriptor_pool_dma);
  if(f->data)
	pci_free_consistent(f->eth->ohci->dev, f->descriptor_pool_size, (void *)f->data, f->data_dma);

	kfree(f);
}

static struct frame* frame_new(unsigned int frame_num, struct eth1394 *eth)
{
	struct frame *f = kmalloc(sizeof(*f), GFP_KERNEL);
	if(!f)
		return NULL;

	f->eth = eth;
	f->frame_num = frame_num;

	f->header_pool = pci_alloc_consistent(f->eth->ohci->dev, PAGE_SIZE, &f->header_pool_dma);
	if(!f->header_pool)
	  goto error;

	debug_printk("eth1394: frame_new: allocated CIP header pool at virt 0x%08lx (contig) dma 0x%08lx size %ld\n",
		     (unsigned long) f->header_pool, (unsigned long) f->header_pool_dma, PAGE_SIZE);

	f->descriptor_pool_size = MAX_PACKETS * sizeof(struct DMA_descriptor_block);
	/* make it an even # of pages */
	f->descriptor_pool_size += PAGE_SIZE - (f->descriptor_pool_size%PAGE_SIZE);

	f->descriptor_pool = pci_alloc_consistent(f->eth->ohci->dev,
						  f->descriptor_pool_size,
						  &f->descriptor_pool_dma);
	if(!f->descriptor_pool)
	  goto error;

	f->data_size = 4096; /* MAX MTU SIZE FOR PACKET */
	f->data = pci_alloc_consistent(f->eth->ohci->dev,f->data_size,&f->data_dma);
	if(!f->data)
	  goto error;

	memset((void *)f->data,0,f->data_size);

	debug_printk("eth1394: frame_new: allocated DMA program memory at virt 0x%08lx (contig) dma 0x%08lx size %ld\n",
		     (unsigned long) f->descriptor_pool, (unsigned long) f->descriptor_pool_dma, f->descriptor_pool_size);

	frame_reset(f);

	return f;

  error:
	if(f)
	  frame_delete(f);
	return NULL;
}

/*** MANAGEMENT FUNCTIONS **************************************************/

static void it_tasklet_func(unsigned long data);
static void ir_tasklet_func(unsigned long data);

static int do_eth1394_init(struct eth1394_priv *priv,unsigned int mtu)
{
  unsigned long flags, new_buf_size;
  struct eth1394 *eth=&priv->eth;

  int i;
  int channel = priv->eth.channel;
  int n_frames = priv->eth.n_frames;
  u64 chan_mask;
  int retval = -EINVAL;

  /* first sanitize all the parameters */
  if( (n_frames < 2) || (n_frames > ETH1394_MAX_FRAMES) )
    goto err;

  if( (channel > 63) || (channel < 0) )
    channel = 63;

  chan_mask = (u64)1 << channel;

  /* calculate what size DMA buffer is needed */
  new_buf_size = mtu;

  /* round up to PAGE_SIZE */
  if(new_buf_size % PAGE_SIZE) new_buf_size += PAGE_SIZE - (new_buf_size % PAGE_SIZE);

  /* try to claim the ISO channel */
  spin_lock_irqsave(&eth->ohci->IR_channel_lock, flags);
  if(eth->ohci->ISO_channel_usage & chan_mask) {
    spin_unlock_irqrestore(&video->ohci->IR_channel_lock, flags);
    retval = -EBUSY;
    goto err;
  }
  eth->ohci->ISO_channel_usage |= chan_mask;
  spin_unlock_irqrestore(&video->ohci->IR_channel_lock, flags);

  eth->channel = channel;

	/* initialize misc. fields of video */
  eth->n_frames = n_frames;

  eth->active_rx_frame = -1;

  eth->first_run = 1;


  /* find and claim DMA contexts on the OHCI card */

  /* XXX this should be the last step of initialization, since the interrupt
     handler uses ohci_i*_ctx to indicate whether or not it is safe to touch
     frames. I'm not making this change quite yet, since it would be better
     to clean up the init/shutdown process first.*/
  if(eth->ohci_it_ctx == -1) {
    printk("ohci1394_init_iso_tasklet it_tasklet_func\n");
    ohci1394_init_iso_tasklet(&eth->it_tasklet, OHCI_ISO_TRANSMIT,
			      it_tasklet_func, (unsigned long) eth);

    if (ohci1394_register_iso_tasklet(eth->ohci, &eth->it_tasklet) < 0) {
      printk(KERN_ERR "eth1394: could not find an available IT DMA context\n");
      retval = -EBUSY;
      goto err_ctx;
    }
    else {
      eth->ohci_it_ctx = eth->it_tasklet.context;
      debug_printk("eth1394: claimed IT DMA context %d\n", eth->ohci_it_ctx);
    }
  }

  if(eth->ohci_ir_ctx == -1) {
    printk("ohci1394_init_iso_tasklet ir_tasklet_func\n");
    ohci1394_init_iso_tasklet(&eth->ir_tasklet, OHCI_ISO_RECEIVE,
			      ir_tasklet_func, (unsigned long) eth);

    if (ohci1394_register_iso_tasklet(eth->ohci, &eth->ir_tasklet) < 0) {
      printk(KERN_ERR "eth1394: could not find an available IR DMA context\n");
      retval = -EBUSY;
      goto err_ctx;
    }
    else {
      eth->ohci_ir_ctx = eth->ir_tasklet.context;
      debug_printk("eth1394: claimed IR DMA context %d\n", eth->ohci_ir_ctx);
    }
  }


  /* allocate struct frames */
  for(i = 0; i < n_frames; i++) {
    eth->rx_frames[i] = frame_new(i, eth);

    if(!eth->rx_frames[i]) {
      printk(KERN_ERR "eth1394: Cannot allocate frame structs\n");
      retval = -ENOMEM;
      goto err_frames;
    }
  }

  for(i=0; i<n_frames; i++) {
    eth->tx_frames[i] = frame_new(i,eth);
    if(!eth->tx_frames[i]) {
      printk(KERN_ERR "eth1394: Cannot allocate tx_frame structs\n");
      retval = -ENOMEM;
      goto err_frames;
    }
  }

  /* set up register offsets for IT context */
  /* IT DMA context registers are spaced 16 bytes apart */
  eth->ohci_IsoXmitContextControlSet = OHCI1394_IsoXmitContextControlSet+16*eth->ohci_it_ctx;
  eth->ohci_IsoXmitContextControlClear = OHCI1394_IsoXmitContextControlClear+16*eth->ohci_it_ctx;
  eth->ohci_IsoXmitCommandPtr = OHCI1394_IsoXmitCommandPtr+16*eth->ohci_it_ctx;

  /* enable interrupts for IT context */
  reg_write(eth->ohci, OHCI1394_IsoXmitIntMaskSet, (1 << eth->ohci_it_ctx));
  debug_printk("eth1394: interrupts enabled for IT context %d\n", eth->ohci_it_ctx);

  /* set up register offsets for IR context */
  /* IR DMA context registers are spaced 32 bytes apart */
  eth->ohci_IsoRcvContextControlSet = OHCI1394_IsoRcvContextControlSet+32*eth->ohci_ir_ctx;
  eth->ohci_IsoRcvContextControlClear = OHCI1394_IsoRcvContextControlClear+32*eth->ohci_ir_ctx;
  eth->ohci_IsoRcvCommandPtr = OHCI1394_IsoRcvCommandPtr+32*eth->ohci_ir_ctx;
  eth->ohci_IsoRcvContextMatch = OHCI1394_IsoRcvContextMatch+32*eth->ohci_ir_ctx;

  /* enable interrupts for IR context */
  reg_write(eth->ohci, OHCI1394_IsoRecvIntMaskSet, (1 << eth->ohci_ir_ctx) );
  debug_printk("eth1394: interrupts enabled for IR context %d\n", eth->ohci_ir_ctx);


  receive_packets(eth);

  start_dma_receive(eth);

  return 0;

  err_frames:
  for(i = 0; i < n_frames; i++) {
    if(eth->rx_frames[i])
      frame_delete(eth->rx_frames[i]);
    if(eth->tx_frames[i])
      frame_delete(eth->tx_frames[i]);
  }
  eth->n_frames = 0;

  err_ctx:
  if(eth->ohci_it_ctx != -1) {
    ohci1394_unregister_iso_tasklet(eth->ohci, &eth->it_tasklet);
    eth->ohci_it_ctx = -1;
  }
  if(eth->ohci_ir_ctx != -1) {
    ohci1394_unregister_iso_tasklet(eth->ohci, &eth->ir_tasklet);
    eth->ohci_ir_ctx = -1;
  }

  spin_lock_irqsave(&eth->ohci->IR_channel_lock, flags);
  eth->ohci->ISO_channel_usage &= ~chan_mask;
  spin_unlock_irqrestore(&eth->ohci->IR_channel_lock, flags);
  err:
  return retval;
}


/* *********************************************** */


/*
 * NODE MAP MANAGEMENT
 * This is a supplement to the arp process to keep private information about remote nodes
 */

#if 0
static void node_map_delete_all(struct eth1394_priv *priv)
{
  struct node_map *node=NULL;
  struct list_head *lh;

  spin_lock(&priv->node_map_lock);
  while(!list_empty(&priv->node_map_list))
  {
    lh = &priv->node_map_list;
    list_del(lh);

    node = list_entry(lh,struct node_map, list);
    kfree((void *)node);
  }
  spin_unlock(&priv->node_map_lock);
}
#endif



static struct node_map *eth1394_find_node_map(nodeid_t id,struct eth1394_priv *priv)
{
  struct node_map *node=NULL;
  struct list_head *lh;
  int found=0;

  spin_lock(&priv->node_map_lock);

  list_for_each(lh,&priv->node_map_list) {
    node=list_entry(lh,struct node_map,list);
    if(node->id==id) {
      found=1;
      break;
    }
  }

  spin_unlock(&priv->node_map_lock);

  return(found==1?node:NULL);
}

static struct node_map *eth1394_add_node_map(struct eth1394_priv *priv,nodeid_t id, u64 addr)
{
  struct node_map *node;

  printk("*** ADD NODE MAP\n");
  printk("eth1394_add_node_map id %04x %08x",(u16)id,(u32)(addr>>32));
  printk("%08x ",(u32)addr);
  printk("****************\n");

  node=(struct node_map *)kmalloc(sizeof(struct node_map), SLAB_KERNEL);
  if(node != NULL) {
    INIT_LIST_HEAD(&node->list);
    node->id=id;
    node->addr=addr;

    spin_unlock(&priv->node_map_lock);
    list_add_tail(&node->list,&priv->node_map_list);
    spin_unlock(&priv->node_map_lock);
  }

  return(node);
}


/* *********************************************** */


/* Find our host_info struct for a given host pointer. Must be called
 * under spinlock.  */
static inline struct host_info *find_host_info (struct hpsb_host *host)
{
	struct list_head *lh;
	struct host_info *hi;

	lh = host_info_list.next;
	while (lh != &host_info_list) {
		hi = list_entry (lh, struct host_info, list);

		if (hi->host == host)
			return hi;

		lh = lh->next;
	}
	return NULL;
}

/* Find the network device for our host */
static inline struct net_device *eth1394_find_dev (struct hpsb_host *host)
{
	struct host_info *hi;

	spin_lock_irq (&host_info_lock);
	hi = find_host_info (host);
	spin_unlock_irq (&host_info_lock);

	if (hi == NULL)
		return NULL;

	return hi->dev;
}




/* Packet debug functions ******************** */
#if ETH1394_DEBUG_LEVEL >= 2
static void dump_gasp_header(struct gasp_header *gasp_header)
{
  printk("-- gasp header --\n");
  printk("  source id %04x\n",gasp_header->source_id);
  printk("  specifier_id_hi %04x\n",gasp_header->specifier_id_hi);
  printk("  specifier_id_lo %02x\n",gasp_header->specifier_id_lo);
  printk("  version  %06x\n",gasp_header->version);
}

static void dump_ipv4_packet(int data)
{
}

static void dump_1394arp_packet(struct iso_ppb_with_header *header,int data)
{
  struct eth1394_arp *arp=(struct eth1394_arp *)data;

  if(header && header->length!=sizeof(struct eth1394_arp)+(3*4)) {
    printk("arp1394 data length incorrect %d (should be %d)\n",header->length,sizeof(struct eth1394_arp)+(3*4));
  }
  printk("protocol      0x%04x\n",be16_to_cpu(arp->protocol));
  printk("hardware_type 0x%04x\n",be16_to_cpu(arp->hardware_type));
  printk("opcode        0x%04x\n",be16_to_cpu(arp->opcode));
  printk("ip_addr_len     %d\n",arp->ip_addr_len);
  printk("hw_addr_len     %d\n",arp->hw_addr_len);
  printk("sender_unique_id_hi 0x%08x\n",ntohl(arp->sender_unique_id_hi));
  printk("sender_unique_id_lo 0x%08x\n",ntohl(arp->sender_unique_id_lo));
  printk("sender_unicast_fifo_hi %04x\n",ntohs(arp->sender_unicast_fifo_hi));
  printk("sspd          0x%02x\n",arp->sspd);
  printk("sender_max_rec 0x%02x\n",arp->sender_max_rec);
  printk("sender_unicast_fifo_lo 0x%08x\n",ntohl(arp->sender_unicast_fifo_lo));
  printk("sender_ip_address 0x%08x\n",ntohl(arp->sender_ip_address));
  printk("target_ip_address 0x%08x\n",ntohl(arp->target_ip_address));
}

static void dump_mcap_packet(int data)
{
}


static void dump_packet(char *s,int data,int len)
{
  int i=0;
  struct iso_ppb_with_header *header=(struct iso_ppb_with_header *)data;
  struct eth1394_encap_header *encap=(struct eth1394_encap_header *)(data+(4*4));

  printk("timestamp \t%04x\n",header->timestamp);
  printk("length    \t%04x\n",header->length);
  printk("tag       \t%01x\n",header->tag);
  printk("chanNum   \t%03x\n",header->chanNum);
  printk("tcode     \t%02x\n",header->tcode);
  printk("sy        \t%02x\n",header->sy);

  printk(" encap lf %d ether_type %04x\n",encap->lf,be16_to_cpu(encap->ether_type));

  switch(be16_to_cpu(encap->ether_type)) {
    case 0x0800:
      dump_ipv4_packet(header,data + sizeof(struct iso_ppb_with_header) + sizeof(struct eth1394_encap_header))
      break;
    case 0x0806:
      dump_gasp_header((struct gasp_header *)(data + sizeof(struct iso_ppb_with_header)));
      dump_1394arp_packet(header,data+(5*4));
      break;
    case 0x8861:
      dump_mcap_packet(data);
      break;
    default:
      printk("Unknown packet type %04x\n",be16_to_cpu(encap->ether_type));
  }
}
#endif

/* ************************************************** */

/* *** Packet transmittion functions **************** */

static void it_tasklet_func(unsigned long data)
{
#if 0
	struct eth1394 *eth = (struct eth1394*) data;

	spin_lock(&eth->spinlock);

	if( (eth->ohci_it_ctx != -1) &&
	    (reg_read(eth->ohci, eth->ohci_IsoXmitContextControlSet) & (1 << 10)) ) {

	}

	spin_unlock(&eth->spinlock);
#endif
}

/* ************************************************** */

/* *** Packet reception functions ******************* */
static struct sk_buff *process_arp_packet_rx(struct eth1394_priv *priv,
					     struct gasp_header *gasp_header,
					     struct eth1394_encap_header *encap,
					     struct eth1394_arp *arp)
{
  struct eth1394_mac_header *mac_header;
  struct eth_arp *etharp;
  struct sk_buff *skb = NULL;
  struct node_map *node;

  /* Allocate memory for received packet */
  skb=dev_alloc_skb(sizeof(struct eth1394_mac_header) + sizeof(struct eth_arp));
  if(!skb) {
    printk("Unable to allocate memory for sk_buff\n");
    return(NULL);
  }

  /* Create a mac header so that the upper layers will work ok */
  mac_header = (struct eth1394_mac_header *)skb_put(skb,sizeof(struct eth1394_mac_header));
  mac_header->source=gasp_header->source_id;
  mac_header->target=0;
  mac_header->type=arp->protocol;
  skb_pull(skb,sizeof(struct eth1394_mac_header));

  /* Add the arp to the packet ensuring the data format is correct for the upper levels */
  etharp = (struct eth_arp *)skb_put(skb,sizeof(struct eth_arp));
  memcpy(&etharp->arphdr,arp,sizeof(struct arphdr));
  // Force 16 bit ids (use the source ID of the node);
  etharp->arphdr.ar_hln=2;

  // Populate the rest of the arp structure is the upper level would expect
  etharp->sender_hw_address=gasp_header->source_id;
  etharp->sender_ip_address=arp->sender_ip_address;
  etharp->target_hw_addr=0;
  etharp->target_ip_address=arp->target_ip_address;

  /* Write metadata ready for upper levels (this is instead of calling eth_type_trans) */
  skb->protocol = encap->ether_type;
  skb->mac.raw = (char *)mac_header;
  skb->ip_summed = CHECKSUM_UNNECESSARY;

  node=eth1394_find_node_map(be16_to_cpu(gasp_header->source_id),priv);
  if(node==NULL)
  {
    eth1394_add_node_map(priv,be16_to_cpu(gasp_header->source_id),
			 ((u64)ntohs(arp->sender_unicast_fifo_hi)<<32)|ntohl(arp->sender_unicast_fifo_lo));
  }

  return(skb);
}

static struct sk_buff *process_ip_packet_rx(struct eth1394_encap_header *encap,
					    int data)
{
  return(NULL);
}

static struct sk_buff *eth1394_process_rx_packet(struct net_device *dev,struct eth1394_priv *priv,int data)
{
  struct gasp_header *gasp_header=(struct gasp_header *)(data+sizeof(struct iso_ppb_with_header));
  struct eth1394_encap_header *encap=(struct eth1394_encap_header *)(data+(4*4));
  struct sk_buff *skb=NULL;
  int ext_header_len=sizeof(struct iso_ppb_with_header)+
		     sizeof(struct gasp_header)+sizeof(struct eth1394_encap_header);


  switch(be16_to_cpu(encap->ether_type))
  {
    case ETH_P_ARP:
      skb=process_arp_packet_rx(priv,gasp_header,encap,(struct eth1394_arp *)(data+ext_header_len));
      break;

    case ETH_P_IP:
      skb=process_ip_packet_rx(encap,data+ext_header_len);
      break;

    default:
      printk("Ignored packet %04x\n",be16_to_cpu(encap->ether_type));
  }

  if(skb)
  {
    skb->dev = dev;
  }

  return(skb);
}

static void ir_tasklet_func(unsigned long data)
{
	struct eth1394 *eth = (struct eth1394*) data;

	spin_lock(&eth->spinlock);

	if( (eth->ohci_ir_ctx != -1)
	    && (reg_read(eth->ohci, eth->ohci_IsoRcvContextControlSet) & (1 << 10)) )
	{
	  struct net_device *dev=eth1394_find_dev(eth->ohci->host);
	  struct eth1394_priv *priv;
	  struct sk_buff *skb;

	  if(!dev)
	  {
	    printk("Unable to find net_device assocuated with this packet\n");
	    return;
	  }

	  priv=(struct eth1394_priv *)dev->priv;

	  skb = eth1394_process_rx_packet(dev,priv,eth->rx_frames[eth->active_rx_frame]->data);

	  if(skb)
	  {
	    priv->stats.rx_packets++;
	    priv->stats.rx_bytes+=skb->len;
	    netif_rx(skb);
	  }
	  else
	  {
	    priv->stats.rx_dropped++;
	    priv->stats.rx_errors++;
	  }

	  /* Increment the active frame */
	  eth->active_rx_frame = (eth->active_rx_frame + 1) % eth->n_frames;

	} /* receive interrupt */

	spin_unlock(&eth->spinlock);
}

/* Packet reception. We convert the IP1394 encapsulation header to an
 * ethernet header, and fill it with some of our other fields. This is
 * an incoming packet from the 1394 bus.  */
static int eth1394_write (struct hpsb_host *host, int srcid, int destid,
			    quadlet_t *data, u64 addr, unsigned int len, u16 fl)
{
	struct sk_buff *skb;
	unsigned long flags;
	struct net_device *dev = eth1394_find_dev (host);
	struct eth1394_priv *priv;
	struct eth1394_mac_header *mac_header;
	struct eth1394_encap_header *encap;

	if (dev == NULL) {
		ETH1394_PRINT_G (KERN_ERR, "Could not find net device for host %p\n",
				 host);
		return RCODE_ADDRESS_ERROR;
	}

	priv = (struct eth1394_priv *)dev->priv;

	/* A packet has been received by the ieee1394 bus. Build an skbuff
	 * around it so we can pass it to the high level network layer. */

	skb = dev_alloc_skb (sizeof(struct eth1394_mac_header) + sizeof(struct eth1394_encap_header) + len);
	if (!skb) {
		HPSB_PRINT (KERN_ERR, "eth1394 rx: low on mem\n");
		priv->stats.rx_dropped++;
		return RCODE_ADDRESS_ERROR;
	}

	// Check for protocol and encapsulation
	encap = (struct eth1394_encap_header *)data;

	/* Create a mac header so that the upper layers will work ok */
	mac_header = (struct eth1394_mac_header *)skb_put(skb,sizeof(struct eth1394_mac_header));
	mac_header->source=srcid;
	mac_header->target=host->node_id & NODE_MASK;//0;
	mac_header->type=encap->ether_type;

	skb_pull(skb,sizeof(struct eth1394_mac_header));

	// Copy payload into buffer (without the encapsulation header)
	memcpy(skb_put(skb, len), (void *)((int)data+sizeof(struct eth1394_encap_header)), len-sizeof(struct eth1394_encap_header));

	/* Write metadata, and then pass to the receive level */
	skb->dev = dev;
	skb->protocol = encap->ether_type;
	skb->mac.raw = (char *)mac_header;
	skb->ip_summed = CHECKSUM_UNNECESSARY;	/* don't check it */

	spin_lock_irqsave (&priv->lock, flags);

	netif_stop_queue(dev);
	if (netif_rx (skb) == NET_RX_DROP) {
		priv->stats.rx_errors++;
		priv->stats.rx_dropped++;
		goto bad_proto;
	}

	/* Statistics */
	priv->stats.rx_packets++;
	priv->stats.rx_bytes += skb->len;

bad_proto:
	netif_start_queue(dev);
	spin_unlock_irqrestore (&priv->lock, flags);

	dev->last_rx = jiffies;

	return RCODE_COMPLETE;
}


/* ***************************************************************** */


/* This is called after an "ifup" */
static int eth1394_open (struct net_device *dev)
{
	struct eth1394_priv *priv = (struct eth1394_priv *)dev->priv;

	/* Set the spinlock before grabbing IRQ! */
	priv->lock = SPIN_LOCK_UNLOCKED;

	netif_start_queue (dev);
	return 0;
}

/* This is called after an "ifdown" */
static int eth1394_stop (struct net_device *dev)
{
	netif_stop_queue (dev);
	return 0;
}

/* Return statistics to the caller */
static struct net_device_stats *eth1394_stats (struct net_device *dev)
{
	return &(((struct eth1394_priv *)dev->priv)->stats);
}

/* What to do if we timeout. I think a host reset is probably in order, so
 * that's what we do. Should we increment the stat counters too?  */
static void eth1394_tx_timeout (struct net_device *dev)
{
	ETH1394_PRINT (KERN_ERR, dev->name, "Timeout, resetting host %s\n",
		       ((struct eth1394_priv *)(dev->priv))->host->driver->name);

	highlevel_host_reset (((struct eth1394_priv *)(dev->priv))->host);

	netif_wake_queue (dev);
}

/* We need to encapsulate the standard header with our own. We use the
 * ethernet header's proto for our own.
 *
 * XXX: This is where we need to create a list of skb's for fragmented
 * packets.  */
static inline void eth1394_encapsulate (struct sk_buff *skb, struct net_device *dev,
			    int proto)
{
	union eth1394_hdr *hdr =
		(union eth1394_hdr *)skb_push (skb, hdr_type_len[ETH1394_HDR_LF_UF]);

	hdr->common.lf = ETH1394_HDR_LF_UF;
	hdr->words.word1 = htons(hdr->words.word1);
	hdr->uf.ether_type = proto;

	return;
}


/* Convert the ip arp packet to an eth1394_arp style packet and broadcast the response
 * The spec (rfc1396 section 5) states that arp packets are transmitted asynchronously
 * in GASP format */
static struct sk_buff *eth1394_process_arp_tx(struct sk_buff *skb, struct net_device *dev)
{
  struct eth1394_priv *priv = (struct eth1394_priv *)(dev->priv);
  struct sk_buff *arp_skb=NULL;
  struct gasp_header *gasp_header;
  struct eth1394_encap_header *encap;
  struct eth1394_arp *arp;
  u16 phy_id = priv->host->node_id & NODE_MASK;

  // Check that the buffer is of the correct size for transmission
  arp_skb=dev_alloc_skb(sizeof(struct gasp_header) + sizeof(struct eth1394_encap_header) + sizeof(struct eth1394_arp));
  if(arp_skb==NULL)
    goto error;

  gasp_header = (struct gasp_header *)skb_put(arp_skb,sizeof(struct gasp_header));
  gasp_header->source_id=cpu_to_be16(priv->host->node_id);
  gasp_header->specifier_id_hi = 0x0000;
  gasp_header->specifier_id_lo = 0x5e;
  gasp_header->version = 0x010000;

  encap = (struct eth1394_encap_header *)skb_put(arp_skb,sizeof(struct eth1394_encap_header));
  encap->lf=0; /* Unfragmented section */
  encap->reserved=0;
  encap->ether_type=__constant_htons(0x0806);

  arp = (struct eth1394_arp *)skb_put(arp_skb,sizeof(struct eth1394_arp));
  memcpy(arp,skb->data,8);
  arp->hw_addr_len=16; // Modify the default hw addr len
  arp->sender_unique_id_hi = cpu_to_be32(priv->eui[phy_id]>>32);
  arp->sender_unique_id_lo = cpu_to_be32(priv->eui[phy_id]);
  arp->sender_max_rec =  priv->max_rec[phy_id];
  arp->sspd = priv->sspd[phy_id];
  arp->sender_unicast_fifo_hi = htons(priv->fifo_hi[phy_id]);
  arp->sender_unicast_fifo_lo = htonl(priv->fifo_lo[phy_id]);
  arp->sender_ip_address = *(u32 *)(skb->data+8+2);
  arp->target_ip_address = *(u32 *)(skb->data+8+2+4+2);

#if 0
  {
    int x=0;
    printk("ARP RESPONSE\n");
    for(; x<skb->len; x++) {
      if(x%4==0) printk("  ");
      printk("%02x ",skb->data[x]);
      if(x%4==3) printk("\n");
    }
  }
  dump_1394arp_packet(NULL,arp);
#endif

  // Delete the old buffer
  dev_kfree_skb(skb);

  return arp_skb;

  error:
  if(arp_skb) dev_kfree_skb(arp_skb);
  if(skb) dev_kfree_skb(skb);
  return NULL;
}

static struct sk_buff *eth1394_process_ip_tx(struct sk_buff *skb, struct eth1394_priv *priv)
{
  struct eth1394_encap_header *encap=NULL;

  // Push the encap header at the begining of the frame
  // This is Ok so long as the ethhdr structure is no longer required
  encap = (struct eth1394_encap_header *)skb_push(skb,sizeof(struct eth1394_encap_header));

  encap->lf=0; /* Unfragmented packet */
  encap->reserved=0;
  encap->ether_type=htons(ETH_P_IP);

  return skb;
}


static int eth1394_change_mtu(struct net_device *dev, int new_mtu)
{
//	if ((new_mtu < 68) || (new_mtu > ETH1394_REGION_ADDR_LEN))
//		return -EINVAL;
	dev->mtu = new_mtu;
	return 0;
}

static int eth1394_set_mac_address(struct net_device *dev,void *addr)
{
  printk("Mac address of device may have changed\n");
  return(0);
}

static inline void eth1394_register_limits (int nodeid, unsigned char max_rec,
				       unsigned char sspd, u64 eui, u16 fifo_hi,
				       u32 fifo_lo, struct eth1394_priv *priv)
{
	int i;

	if (nodeid < 0 || nodeid >= ALL_NODES) {
		ETH1394_PRINT_G (KERN_ERR, "Cannot register invalid nodeid %d\n", nodeid);
		return;
	}

	priv->max_rec[nodeid]	= max_rec;
	priv->sspd[nodeid]	= sspd;
	priv->fifo_hi[nodeid]	= fifo_hi;
	priv->fifo_lo[nodeid]	= fifo_lo;
	priv->eui[nodeid]	= eui;

	/* 63 is used for broadcasts to all hosts. It is equal to the
	 * minimum of all registered nodes. A registered node is one with
	 * a nonzero offset. Set the values rediculously high to start. We
	 * know we have atleast one to change the default to.  */
	sspd = 0xff;
	max_rec = 0xff;
	for (i = 0; i < ALL_NODES; i++) {
		if (!priv->fifo_hi && !priv->fifo_lo) continue; /* Unregistered */
		if (priv->max_rec[i] < max_rec) max_rec = priv->max_rec[i];
		if (priv->sspd[i] < sspd) sspd = priv->sspd[i];
	}

	priv->max_rec[ALL_NODES] = max_rec;
	priv->sspd[ALL_NODES] = sspd;

	return;
}

static void eth1394_reset_priv (struct net_device *dev, int set_mtu)
{
	unsigned long flags;
	struct eth1394_priv *priv = (struct eth1394_priv *)dev->priv;
	int phy_id = priv->host->node_id & NODE_MASK;

	spin_lock_irqsave (&priv->lock, flags);

	priv->eth.ohci=(struct ti_ohci *)priv->host->hostdata;
	priv->eth.n_frames = ETH1394_MAX_FRAMES;

	/* Clear the speed/payload/offset tables */
	memset (priv->max_rec, 0, sizeof (priv->max_rec));
	memset (priv->sspd, 0, sizeof (priv->sspd));
	memset (priv->fifo_hi, 0, sizeof (priv->fifo_hi));
	memset (priv->fifo_lo, 0, sizeof (priv->fifo_lo));

	/* Register our limits now */
	eth1394_register_limits (phy_id, (be32_to_cpu(priv->host->csr.rom[2]) >> 12) & 0xf,
				   priv->host->speed_map[(phy_id << 6) + phy_id],
				   (u64)(((u64)be32_to_cpu(priv->host->csr.rom[3]) << 32) |
				   be32_to_cpu(priv->host->csr.rom[4])),
				   ETH1394_REGION_ADDR >> 32,
				   ETH1394_REGION_ADDR & 0xffffffff, priv);

	/* We'll use our max_rec as the default mtu */
	if (set_mtu)
		dev->mtu = (1 << (priv->max_rec[phy_id] + 1)) - sizeof (union eth1394_hdr);

	/* Set our hardware address while we're at it */
	*(nodeid_t *)dev->dev_addr = htons (priv->host->node_id);

	spin_unlock_irqrestore (&priv->lock, flags);


	/* Remove all entries from the node map */
//	node_map_delete_all(priv);
}

static int eth1394_tx (struct sk_buff *skb, struct net_device *dev);


/* This function is called by register_netdev */
static int eth1394_init_dev (struct net_device *dev)
{
	/* Our functions */
	dev->open		= eth1394_open;
	dev->stop		= eth1394_stop;
	dev->hard_start_xmit	= eth1394_tx;
	dev->get_stats		= eth1394_stats;
	dev->tx_timeout		= eth1394_tx_timeout;
	dev->change_mtu		= eth1394_change_mtu;

	dev->set_mac_address    = eth1394_set_mac_address;

	/* Some constants */
	dev->watchdog_timeo	= ETH1394_TIMEOUT;
	dev->flags		= IFF_BROADCAST; /* TODO: Support IFF_BROADCAST */
	dev->features		= NETIF_F_NO_CSUM|NETIF_F_SG|NETIF_F_HIGHDMA|NETIF_F_FRAGLIST;
	dev->type               = ARPHRD_IEEE1394;
	dev->addr_len		= 2;
	dev->hard_header_len    = 2;

	eth1394_reset_priv (dev, 1);

	SET_MODULE_OWNER(dev);

	return 0;
}


static int eth1394_init(struct ti_ohci *ohci)
{
	struct net_device *dev = NULL;
	struct eth1394_priv *priv;
	struct host_info *hi = NULL;

	dev = alloc_etherdev(sizeof (struct eth1394_priv));
	if (dev == NULL)
		goto out;

	dev->init = eth1394_init_dev;
	priv = (struct eth1394_priv *)dev->priv;
	priv->host = ohci->host;
	INIT_LIST_HEAD(&priv->node_map_list);
	spin_lock_init(&priv->node_map_lock);


	hi = (struct host_info *)kmalloc (sizeof (struct host_info),
					  in_interrupt() ? SLAB_ATOMIC : SLAB_KERNEL);
	if (hi == NULL)
		goto out;

	if (register_netdev (dev)) {
		ETH1394_PRINT (KERN_ERR, dev->name, "Error registering network driver\n");
		goto out;
	}

	ETH1394_PRINT (KERN_ERR, dev->name, "IEEE-1394 IPv4 over 1394 Ethernet (%s)\n",
		       ohci->host->driver->name);

	INIT_LIST_HEAD (&hi->list);
	hi->host = ohci->host;
	hi->dev = dev;

	spin_lock_irq (&host_info_lock);
	list_add_tail (&hi->list, &host_info_list);
	spin_unlock_irq (&host_info_lock);


	priv->eth.channel=(ohci->host->csr.broadcast_channel &0x3f);
	priv->eth.ohci_it_ctx=-1;
	priv->eth.ohci_ir_ctx=-1;

	do_eth1394_init(priv,dev->mtu);

	return 0;

out:
	if (dev != NULL)
		kfree (dev);
	if ( hi )
	        kfree (hi);
	ETH1394_PRINT_G (KERN_ERR, "Out of memory\n");
	return -1;
}

/*
 * This function is called every time a card is found. It is generally called
 * when the module is installed. This is where we add all of our ethernet
 * devices. One for each host.
 */
static void eth1394_add_host (struct hpsb_host *host)
{
	struct ti_ohci *ohci=NULL;

	/* We only work with the OHCI-1394 driver */
	if (strcmp(host->driver->name, OHCI1394_DRIVER_NAME))
		return;

	ohci = (struct ti_ohci *)host->hostdata;

	eth1394_init(ohci);
}

/* Remove a card from our list */
static void eth1394_remove_host (struct hpsb_host *host)
{
	struct host_info *hi;

	spin_lock_irq (&host_info_lock);
	hi = find_host_info (host);
	if (hi != NULL) {
		unregister_netdev (hi->dev);
		kfree (hi->dev);
		list_del (&hi->list);
		kfree (hi);
	}
	spin_unlock_irq (&host_info_lock);

	return;
}

/* A reset has just arisen */
static void eth1394_host_reset (struct hpsb_host *host)
{
	struct net_device *dev = eth1394_find_dev(host);

	/* This can happen for hosts that we don't use */
	if (dev == NULL)
		return;

	printk("eth1394_host_reset\n");

	/* Reset our private host data, but not our mtu */
	netif_stop_queue (dev);
	eth1394_reset_priv (dev, 0);
	// NEED TO REMOVE ALL ENTRIES IN THE ARP TABLE FOR THIS DEVICE !!!!!
#if 0
	{
	  struct ifreq ifr;
	  int err;
	  memcpy(ifr.ifr_name,dev->name,IFNAMSIZ);
	  ifr.ifr_hwaddr.sa_family=dev->type;
	  err=dev_ioctl(SIOCSIFHWADDR,(void *)&ifr);
	  printk("ioctl err %d\n",err);
	}
#endif
	netif_wake_queue (dev);
}

/* This function is our scheduled write */
static void hpsb_write_sched (void *__ptask)
{
	struct packet_task *ptask = (struct packet_task *)__ptask;
	struct sk_buff *skb = ptask->skb;
	struct net_device *dev = ptask->skb->dev;
	struct eth1394_priv *priv = (struct eth1394_priv *)dev->priv;
        unsigned long flags;

	spin_lock_irqsave (&priv->lock, flags);

	if (!hpsb_write(priv->host, ptask->dest_node,
			get_hpsb_generation(priv->host),
			ptask->addr, (quadlet_t *)skb->data, skb->len)) {
		priv->stats.tx_bytes += skb->len;
		priv->stats.tx_packets++;
	} else {
		priv->stats.tx_dropped++;
		priv->stats.tx_errors++;
		if (netif_queue_stopped (dev))
			netif_wake_queue (dev);
	}
	spin_unlock_irqrestore (&priv->lock, flags);

	dev->trans_start = jiffies;

	dev_kfree_skb(skb);
	kmem_cache_free(packet_task_cache, ptask);

	return;
}

static int eth1394_tx_gasp(struct sk_buff *skb,struct eth1394_priv *priv)
{
  struct frame *frame=priv->eth.tx_frames[priv->eth.active_rx_frame];
  struct DMA_descriptor_block *block;
  dma_addr_t block_dma;

  // Check that the skb will fit in the frame.  I'm not supporting fragmented gasp
  // packets at the moment
  if(frame->data_size<skb->len) {
    printk("eth1394_tx_gasp packet too big for tx frame (%d > %d)\n",(u32)skb->len,(u32)frame->data_size);
    return -1;
  }

  /* Copy the data into the transmit buffer */
  memcpy((void *)frame->data,(void *)skb->data,skb->len);

  /* Create the dma context program for the transmit frame */
  block = &frame->descriptor_pool[0];
  block_dma = ((unsigned long) block - (unsigned long) frame->descriptor_pool) + frame->descriptor_pool_dma;

  fill_output_more_immediate(&(block->u.out.omi), 3, priv->eth.channel, 0, skb->len);
  fill_output_last(&(block->u.out.u.empty.ol), 0, 1, skb->len, frame->data_dma);

  /* set CommandPtr to address and size of first descriptor block */
  reg_write(priv->eth.ohci, priv->eth.ohci_IsoXmitCommandPtr,
	    frame->descriptor_pool_dma | 3 /*frame->first_n_descriptors*/);
  flush_pci_write(priv->eth.ohci);


  /* clear all bits in ContextControl register */
  reg_write(priv->eth.ohci, priv->eth.ohci_IsoXmitContextControlClear, 0xFFFFFFFF);
  flush_pci_write(priv->eth.ohci);
  wmb();

  /* set the 'run' bit */
  reg_write(priv->eth.ohci, priv->eth.ohci_IsoXmitContextControlSet, 0x8000);
  flush_pci_write(priv->eth.ohci);

  /* Update the frame pointer to the next available */
  priv->eth.active_rx_frame = (priv->eth.active_rx_frame + 1) % priv->eth.n_frames;


  return 0;
}

static int eth1394_tx_ip(struct sk_buff *skb, struct node_map *node)
{
  struct packet_task *ptask = NULL;

  /* TODO: The above encapsulate function needs to recognize when a
   * packet needs to be split for a specified node. It should create
   * a list of skb's that we could then iterate over for the below
   * call to schedule our writes.  */

  ptask = kmem_cache_alloc(packet_task_cache, in_interrupt () ? GFP_ATOMIC : GFP_KERNEL);
  if (ptask == NULL)
    return -ENOMEM;

  ptask->skb = skb;
  ptask->addr = node->addr;
  ptask->dest_node = node->id;

  /* TODO: When 2.4 is out of the way, give each of our ethernet
   * dev's a workqueue to handle these.  */
  HPSB_INIT_WORK(&ptask->tq, hpsb_write_sched, ptask);
  hpsb_schedule_work(&ptask->tq);

  return 0;
}

/* Transmit a packet (called by kernel) */
static int eth1394_tx (struct sk_buff *skb, struct net_device *dev)
{
	int kmflags = in_interrupt () ? GFP_ATOMIC : GFP_KERNEL;
	struct ethhdr *eth;
	struct eth1394_priv *priv = (struct eth1394_priv *)dev->priv;
	unsigned long flags;
	nodeid_t dest_node;
	int ret = 0;

	if ((skb = skb_share_check (skb, kmflags)) == NULL) {
		ret = -ENOMEM;
		goto fail;
	}

	/* Get rid of the ethernet header, but save a pointer */
	eth = (struct ethhdr *)skb->data;
	/*eth = (struct ethhdr *)*/skb_pull (skb, ETH_HLEN);

	/* Save the destination id, and proto for our encapsulation, then
	 * toss the ethernet header aside like the cheap whore it is.  */
	dest_node = ntohs(*(nodeid_t *)(eth->h_dest));

	switch(be16_to_cpu(eth->h_proto))
	{
	  case ETH_P_ARP:
	    skb = eth1394_process_arp_tx(skb,dev);
	    if(!skb)
	      goto fail;

	    eth1394_tx_gasp(skb,priv);
	    dev_kfree_skb(skb);

	    break;

	  case ETH_P_IP:
	  {
	    // Attempt to find the destination address
	    struct node_map *node=eth1394_find_node_map(dest_node,priv);
	    if(!node) {
	      printk("NO NODE FOR ID %04x\n",dest_node);
	      return 0;
	    }

	    skb = eth1394_process_ip_tx(skb,priv);
	    if(!skb)
	      goto fail;

	    eth1394_tx_ip(skb,node);
	  }
	    break;

	  default:
	    printk("Ignored packet %04x\n",be16_to_cpu(eth->h_proto));
	}

	return 0;
fail:
	printk("Failed in eth1394_tx\n");

	if (skb != NULL)
		dev_kfree_skb (skb);

	spin_lock_irqsave (&priv->lock, flags);
	priv->stats.tx_dropped++;
	priv->stats.tx_errors++;
	if (netif_queue_stopped (dev))
		netif_wake_queue (dev);
	spin_unlock_irqrestore (&priv->lock, flags);

	return ret;
}

/* Function for incoming 1394 packets */
static struct hpsb_address_ops addr_ops = {
	.write =	eth1394_write,
};

/* Ieee1394 highlevel driver functions */
static struct hpsb_highlevel_ops hl_ops = {
	.add_host =	eth1394_add_host,
	.remove_host =	eth1394_remove_host,
	.host_reset =	eth1394_host_reset,
};

static int __init eth1394_init_module (void)
{
	packet_task_cache = kmem_cache_create("packet_task", sizeof(struct packet_task),
					      0, 0, NULL, NULL);

	/* Register ourselves as a highlevel driver */
	hl_handle = hpsb_register_highlevel (ETH1394_DRIVER_NAME, &hl_ops);

	if (hl_handle == NULL) {
		ETH1394_PRINT_G (KERN_ERR, "No more memory for driver\n");
		return -ENOMEM;
	}

	printk("Register address space %08x",ETH1394_REGION_ADDR>>32);
	printk("%08x\n",ETH1394_REGION_ADDR);

	hpsb_register_addrspace (hl_handle, &addr_ops, ETH1394_REGION_ADDR,
				 ETH1394_REGION_ADDR_END);


	return 0;
}

static void __exit eth1394_exit_module (void)
{
	hpsb_unregister_highlevel (hl_handle);
	kmem_cache_destroy(packet_task_cache);
}

module_init(eth1394_init_module);
module_exit(eth1394_exit_module);

--=-E+Puv10Uvw3B5xkkZJNr
Content-Disposition: attachment; filename=eth1394.h
Content-Type: text/x-c-header; name=eth1394.h; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

/*
 * eth1394.h -- Ethernet driver for Linux IEEE-1394 Subsystem
 *
 * Copyright (C) 2000 Bonin Franck <boninf@free.fr>
 *           (C) 2001 Ben Collins <bcollins@debian.org>
 *           (C) 2003 Matthew Spencer <matthew.spencer@adv.sonybpe.com>
 *
 * Mainly based on work by Emanuel Pirker and Andreas E. Bombe
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software Foundation,
 * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#ifndef __ETH1394_H
#define __ETH1394_H

#include <linux/list.h>
#include "ieee1394.h"
#include "ohci1394.h"
#include "dma.h"

/* Register for incoming packets. This is 8192 bytes, which supports up to
 * 1600mbs. We'll need to change this if that ever becomes "small" :)  */
#define ETH1394_REGION_ADDR_LEN	8192
#define ETH1394_REGION_ADDR           0x0000010000000000ULL
#define ETH1394_REGION_ADDR_END	(ETH1394_REGION_ADDR + ETH1394_REGION_ADDR_LEN)

/* Node set == 64 */
#define NODE_SET			(ALL_NODES + 1)

#define ETH1394_MAX_FRAMES 4


/*
   DMA commands used to program the OHCI's DMA engine

   See the Texas Instruments OHCI 1394 chipset documentation.
*/

struct output_more_immediate { u32 q[8]; };
struct output_more { u32 q[4]; };
struct output_last { u32 q[4]; };
struct input_more { u32 q[4]; };
struct input_last { u32 q[4]; };

/* outputs */

static inline void fill_output_more_immediate(struct output_more_immediate *omi,
					      unsigned char tag,
					      unsigned char channel,
					      unsigned char sync_tag,
					      unsigned int  payload_size)
{
	omi->q[0] = cpu_to_le32(0x02000000 | 8); /* OUTPUT_MORE_IMMEDIATE; 8 is the size of the IT header */
	omi->q[1] = 0;
	omi->q[2] = 0;
	omi->q[3] = 0;

	/* IT packet header */
	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_SPEED_100 */
				  | (tag << 14)
				  | (channel << 8)
				  | (TCODE_ISO_DATA << 4)
				  | (sync_tag) );

	/* reserved field; mimic behavior of my Sony DSR-40 */
	omi->q[5] = cpu_to_le32((payload_size << 16) | (0x7F << 8) | 0xA0);

	omi->q[6] = 0;
	omi->q[7] = 0;
}

static inline void fill_output_last(struct output_last *ol,
				    int want_timestamp,
				    int want_interrupt,
				    unsigned int data_size,
				    unsigned long data_phys_addr)
{
	u32 temp = 0;
	temp |= 1 << 28; /* OUTPUT_LAST */

	if(want_timestamp) /* controller will update timestamp at DMA time */
		temp |= 1 << 27;

	if(want_interrupt)
		temp |= 3 << 20;

	temp |= 3 << 18; /* must take branch */
	temp |= data_size;

	ol->q[0] = cpu_to_le32(temp);
	ol->q[1] = cpu_to_le32(data_phys_addr);
	ol->q[2] = 0;
	ol->q[3] = 0;
}

/* inputs */

static inline void fill_input_last(struct input_last *il,
				    int want_interrupt,
				    unsigned int data_size,
				    unsigned long data_phys_addr)
{
	u32 temp =  3 << 28; /* INPUT_LAST */
	temp |= 8 << 24; /* s = 1, update xferStatus and resCount */
	if (want_interrupt)
		temp |= 3 << 20; /* enable interrupts */
	temp |= 0xC << 16; /* enable branch to address */
	                       /* disable wait on sync field, not used in DV :-( */
	temp |= data_size;

	il->q[0] = cpu_to_le32(temp);
	il->q[1] = cpu_to_le32(data_phys_addr);
	il->q[2] = cpu_to_le32(1); /* branchAddress (filled in later) and Z = 1 descriptor in next block */
	il->q[3] = cpu_to_le32(data_size); /* xferStatus & resCount, resCount must be initialize to data_size */
}


/*
   A "DMA descriptor block" consists of several contiguous DMA commands.
   struct DMA_descriptor_block encapsulates all of the commands necessary
   to send one packet of DV data.

   There are three different types of these blocks:

        1) command to send an empty packet (CIP header only, no DV data):

	    OUTPUT_MORE-Immediate <-- contains the iso header in-line
	    OUTPUT_LAST           <-- points to the CIP header

	2) command to send a full packet when the DV data payload does NOT
	   cross a page boundary:

	    OUTPUT_MORE-Immediate <-- contains the iso header in-line
	    OUTPUT_MORE           <-- points to the CIP header
	    OUTPUT_LAST           <-- points to entire DV data payload

	3) command to send a full packet when the DV payload DOES cross
	   a page boundary:

	    OUTPUT_MORE-Immediate <-- contains the iso header in-line
	    OUTPUT_MORE           <-- points to the CIP header
	    OUTPUT_MORE           <-- points to first part of DV data payload
	    OUTPUT_LAST           <-- points to second part of DV data payload

   This struct describes all three block types using unions.

   !!! It is vital that an even number of these descriptor blocks fit on one
   page of memory, since a block cannot cross a page boundary !!!

 */

struct DMA_descriptor_block {

	union {
		struct {
			/*  iso header, common to all output block types */
			struct output_more_immediate omi;

			union {
				/* empty packet */
				struct {
					struct output_last ol;  /* CIP header */
				} empty;

				/* full packet */
				struct {
					struct output_more om;  /* CIP header */

					union {
				               /* payload does not cross page boundary */
						struct {
							struct output_last ol;  /* data payload */
						} nocross;

				               /* payload crosses page boundary */
						struct {
							struct output_more om;  /* data payload */
							struct output_last ol;  /* data payload */
						} cross;
					} u;

				} full;
			} u;
		} out;

		struct {
			struct input_last il;
		} in;

	} u;

	/* ensure that PAGE_SIZE % sizeof(struct DMA_descriptor_block) == 0
	   by padding out to 128 bytes */
	u32 __pad__[12];
};


struct iso_ppb_with_header {
  u16 timestamp:16;
  u16 unvalid:16;
  u8  sy:4;
  u8  tcode:4;
  u8  chanNum:6;
  u8  tag:2;
  u16 length:16;
} __attribute__((packed));

struct gasp_header {
  u16 source_id:16;
  u16 specifier_id_hi:16;
  u8 specifier_id_lo:8;
  u32 version:24;
} __attribute__((packed));

struct eth1394_encap_header {
  u8 lf:2;
  u16 reserved:14;
  u16 ether_type:16;
} __attribute__((packed));

struct eth1394_mac_header {
  u16 source;
  u16 target;
  u16 type;
//  u32 source_hi:32;
//  u32 source_lo:32;
//  u32 dest_hi:32;
//  u32 dest_lo:32;
//  u16 type:16;
} __attribute__((packed));

struct eth1394_arp {
  u16 hardware_type:16;
  u16 protocol:16;

  u8 hw_addr_len:8;
  u8 ip_addr_len:8;
  u16 opcode:16;

  u32 sender_unique_id_hi;
  u32 sender_unique_id_lo;

  u8 sender_max_rec:8;
  u8 sspd:8;
  u16 sender_unicast_fifo_hi:16;

  u32 sender_unicast_fifo_lo;
  u32 sender_ip_address;
  u32 target_ip_address;
} __attribute__((packed));

struct eth_arp {
  struct arphdr arphdr;

  u16 sender_hw_address:16;
  u32 sender_ip_address:32;
  u16 target_hw_addr:16;
  u32 target_ip_address:32;

} __attribute__((packed));


struct node_map {
  struct list_head list;

  u16 id;
  u64 addr;
  u32 addr_len;
};

struct packet {
  // Pointer to the raw data
  int data;

  u16 dataLength;
  u8  tag;
  u8 channel;
  u8 tcode;
  u8 sy;
};



struct eth1394; /* forward declaration */

struct frame {

	/* points to the struct video_card that owns this frame */
	struct eth1394 *eth;

	/* index of this frame in video_card->frames[] */
	unsigned int frame_num;

	/* FRAME_CLEAR - DMA program not set up, waiting for data
	   FRAME_READY - DMA program written, ready to transmit

	   Changes to these should be locked against the interrupt
	*/
	enum {
		FRAME_CLEAR = 0,
		FRAME_READY
	} state;

	/* whether this frame has been DMA'ed already; used only from
	   the IRQ handler to determine whether the frame can be reset */
	int done;


	/* kernel virtual pointer to the start of this frame's data in
	   the user ringbuffer. Use only for CPU access; to get the DMA
	   bus address you must go through the video->user_dma mapping */
        dma_addr_t    data_dma;
	unsigned long data;
        unsigned long data_size;

	/* Max # of packets per frame */
#define MAX_PACKETS 1


	/* a PAGE_SIZE memory pool for allocating CIP headers
	   !header_pool must be aligned to PAGE_SIZE! */
	struct CIP_header *header_pool;
	dma_addr_t         header_pool_dma;


	/* a physically contiguous memory pool for allocating DMA
	   descriptor blocks; usually around 64KB in size
	   !descriptor_pool must be aligned to PAGE_SIZE! */
	struct DMA_descriptor_block *descriptor_pool;
	dma_addr_t                   descriptor_pool_dma;
	unsigned long                descriptor_pool_size;


	/* # of packets allocated for this frame */
//	unsigned int n_packets;


	/* below are several pointers (kernel virtual addresses, not
	   DMA bus addresses) to parts of the DMA program.  These are
	   set each time the DMA program is written in
	   frame_prepare(). They are used later on, e.g. from the
	   interrupt handler, to check the status of the frame */

	/* points to status/timestamp field of first DMA packet */
	/* (we'll check it later to monitor timestamp accuracy) */
//	u32 *frame_begin_timestamp;

	/* the timestamp we assigned to the first packet in the frame */
//	u32 assigned_timestamp;

	/* pointer to the first packet's CIP header (where the timestamp goes) */
//	struct CIP_header *cip_syt1;

	/* pointer to the second packet's CIP header
	   (only set if the first packet was empty) */
//	struct CIP_header *cip_syt2;

	/* in order to figure out what caused an interrupt,
	   store pointers to the status fields of the two packets
	   that can cause interrupts. We'll check these from the
	   interrupt handler.
	*/
//	u32 *mid_frame_timestamp;
//	u32 *frame_end_timestamp;

	/* branch address field of final packet. This is effectively
	   the "tail" in the chain of DMA descriptor blocks.
	   We will fill it with the address of the first DMA descriptor
	   block in the subsequent frame, once it is ready.
	*/
	u32 *frame_end_branch;

	/* the number of descriptors in the first descriptor block
	   of the frame. Needed to start DMA */
//	int first_n_descriptors;
};


enum modes {
	MODE_RECEIVE,
	MODE_TRANSMIT
};

struct eth1394 {

	/* ohci card to which this instance corresponds */
	struct ti_ohci *ohci;

	/* OHCI card id; the link between the VFS inode and a specific video_card
	   (essentially the device minor number) */
	int id;

	/* entry in eth1394_cards */
	struct list_head list;

	/* handle to /dev/ieee1394/dv/N, NULL if devfs not in use */
	devfs_handle_t devfs_handle;

	/* OHCI card IT DMA context number, -1 if not in use */
	int ohci_it_ctx;
	struct ohci1394_iso_tasklet it_tasklet;

	/* register offsets for current IT DMA context, 0 if not in use */
	u32 ohci_IsoXmitContextControlSet;
	u32 ohci_IsoXmitContextControlClear;
	u32 ohci_IsoXmitCommandPtr;

	/* OHCI card IR DMA context number, -1 if not in use */
	struct ohci1394_iso_tasklet ir_tasklet;
	int ohci_ir_ctx;

	/* register offsets for current IR DMA context, 0 if not in use */
	u32 ohci_IsoRcvContextControlSet;
	u32 ohci_IsoRcvContextControlClear;
	u32 ohci_IsoRcvCommandPtr;
	u32 ohci_IsoRcvContextMatch;


	/* CONCURRENCY CONTROL */

	/* there are THREE levels of locking associated with video_card. */

	/*
	   1) the 'open' flag - this prevents more than one process from
	   opening the device. (the driver currently assumes only one opener).
	   This is a regular int, but use test_and_set_bit() (on bit zero)
	   for atomicity.
	 */
//	unsigned long open;

	/*
	   2) the spinlock - this provides mutual exclusion between the interrupt
	   handler and process-context operations. Generally you must take the
	   spinlock under the following conditions:
	     1) DMA (and hence the interrupt handler) may be running
	     AND
	     2) you need to operate on the video_card, especially active_frame

	     It is OK to play with video_card without taking the spinlock if
	     you are certain that DMA is not running. Even if DMA is running,
	     it is OK to *read* active_frame with the lock, then drop it
	     immediately. This is safe because the interrupt handler will never
	     advance active_frame onto a frame that is not READY (and the spinlock
	     must be held while marking a frame READY).

	     spinlock is also used to protect ohci_it_ctx and ohci_ir_ctx,
	     which can be accessed from both process and interrupt context
	 */
	spinlock_t spinlock;

	/*
	  3) the sleeping semaphore 'sem' - this is used from process context only,
	  to serialize various operations on the video_card. Even though only one
	  open() is allowed, we still need to prevent multiple threads of execution
	  from entering calls like read, write, ioctl, etc.

	  I honestly can't think of a good reason to use dv1394 from several threads
	  at once, but we need to serialize anyway to prevent oopses =).

	  NOTE: if you need both spinlock and sem, take sem first to avoid deadlock!
	 */
//	struct semaphore sem;

	/* people waiting for buffer space, please form a line here... */
//	wait_queue_head_t waitq;

	/* support asynchronous I/O signals (SIGIO) */
//	struct fasync_struct *fasync;

	/* the large, non-contiguous (rvmalloc()) ringbuffer for DV
           data, exposed to user-space via mmap() */
//	unsigned long      dv_buf_size;
//	struct dma_region  dv_buf;


	/* next byte in the ringbuffer that a write() call will fill */
//	size_t write_off;

	struct frame *rx_frames[ETH1394_MAX_FRAMES];

        struct frame *tx_frames[ETH1394_MAX_FRAMES];

	/* n_frames also serves as an indicator that this struct video_card is
	   intialized and ready to run DMA buffers */

	int n_frames;

	/* this is the frame that is currently "owned" by the OHCI DMA controller
	   (set to -1 iff DMA is not running)

	   ! must lock against the interrupt handler when accessing it !

	   RULES:

	       Only the interrupt handler may change active_frame if DMA
	          is running; if not, process may change it

	       If the next frame is READY, the interrupt handler will advance
	       active_frame when the current frame is finished.

	       If the next frame is CLEAR, the interrupt handler will re-transmit
	       the current frame, and the dropped_frames counter will be  incremented.

	       The interrupt handler will NEVER advance active_frame to a
	       frame that is not READY.

	*/
	int active_rx_frame;
        int active_tx_frame;
	int first_run;

	/* the isochronous channel to use */
	int channel;
};


/* Private structure for our ethernet driver */
struct eth1394_priv {
	struct net_device_stats stats;	/* Device stats			 */
	struct hpsb_host *host;		/* The card for this dev	 */
  struct eth1394 eth;
	unsigned char max_rec[NODE_SET];/* Max payload per node		 */
	unsigned char sspd[NODE_SET];	/* Max speed per node		 */
	u16 fifo_hi[ALL_NODES];		/* 16bit hi fifo offset per node */
	u32 fifo_lo[ALL_NODES];		/* 32bit lo fifo offset per node */
	u64 eui[ALL_NODES];		/* EUI-64 per node		 */
	spinlock_t lock;		/* Private lock			 */

  struct list_head node_map_list;
  spinlock_t node_map_lock;
};

struct host_info {
	struct list_head list;
	struct hpsb_host *host;
	struct net_device *dev;
};

/* This is our task struct. It's used for the packet complete callback.  */
struct packet_task {
	struct sk_buff *skb;	/* Socket buffer we are sending */
	nodeid_t dest_node;	/* Destination of the packet */
	u64 addr;		/* Address */
	struct hpsb_queue_struct tq;	/* The task */
};

/* IP1394 headers */
#include <asm/byteorder.h>

/* Unfragmented */
#if defined __BIG_ENDIAN_BITFIELD
struct eth1394_uf_hdr {
	u8 lf:2;
	u16 res:14;
	u16 ether_type;		/* Ethernet packet type */
} __attribute__((packed));
#elif defined __LITTLE_ENDIAN_BITFIELD
struct eth1394_uf_hdr {
	u16 res:14;
	u8 lf:2;
	u16 ether_type;
} __attribute__((packed));
#else
#error Unknown bit field type
#endif

/* First fragment */
#if defined __BIG_ENDIAN_BITFIELD
struct eth1394_ff_hdr {
	u8 lf:2;
	u8 res1:2;
	u16 dg_size:12;		/* Datagram size */
	u16 ether_type;		/* Ethernet packet type */
	u16 dgl;		/* Datagram label */
	u16 res2;
} __attribute__((packed));
#elif defined __LITTLE_ENDIAN_BITFIELD
struct eth1394_ff_hdr {
	u16 dg_size:12;
	u8 res1:2;
	u8 lf:2;
	u16 ether_type;
	u16 dgl;
	u16 res2;
} __attribute__((packed));
#else
#error Unknown bit field type
#endif

/* XXX: Subsequent fragments, including last */
#if defined __BIG_ENDIAN_BITFIELD
struct eth1394_sf_hdr {
	u8 lf:2;
	u8 res1:2;
	u16 dg_size:12;		/* Datagram size */
	u8 res2:6;
	u16 fg_off:10;		/* Fragment offset */
	u16 dgl;		/* Datagram label */
	u16 res3;
} __attribute__((packed));
#elif defined __LITTLE_ENDIAN_BITFIELD
struct eth1394_sf_hdr {
	u16 dg_size:12;
	u8 res1:2;
	u8 lf:2;
	u16 fg_off:10;
	u8 res2:6;
	u16 dgl;
	u16 res3;
} __attribute__((packed));
#else
#error Unknown bit field type
#endif

#if defined __BIG_ENDIAN_BITFIELD
struct eth1394_common_hdr {
	u8 lf:2;
	u16 pad1:14;
} __attribute__((packed));
#elif defined __LITTLE_ENDIAN_BITFIELD
struct eth1394_common_hdr {
	u16 pad1:14;
	u8 lf:2;
} __attribute__((packed));
#else
#error Unknown bit field type
#endif

struct eth1394_hdr_words {
	u16 word1;
	u16 word2;
	u16 word3;
	u16 word4;
};

union eth1394_hdr {
	struct eth1394_common_hdr common;
	struct eth1394_uf_hdr uf;
	struct eth1394_ff_hdr ff;
	struct eth1394_sf_hdr sf;
	struct eth1394_hdr_words words;
};

/* End of IP1394 headers */

/* Fragment types */
#define ETH1394_HDR_LF_UF	0	/* unfragmented		*/
#define ETH1394_HDR_LF_FF	1	/* first fragment	*/
#define ETH1394_HDR_LF_LF	2	/* last fragment	*/
#define ETH1394_HDR_LF_IF	3	/* interior fragment	*/

#define IP1394_HW_ADDR_LEN	16	/* As per RFC		*/

#if 0
/* Our arp packet (ARPHRD_IEEE1394) */
struct eth1394_arp {
	u16 hw_type;		/* 0x0018	*/
	u16 proto_type;		/* 0x0806	*/
	u8 hw_addr_len;		/* 16 		*/
	u8 ip_addr_len;		/* 4		*/
	u16 opcode;		/* ARP Opcode	*/
	/* Above is exactly the same format as struct arphdr */

	u64 s_uniq_id;		/* Sender's 64bit EUI			*/
	u8 max_rec;		/* Sender's max packet size		*/
	u8 sspd;		/* Sender's max speed			*/
	u16 fifo_hi;		/* hi 16bits of sender's FIFO addr	*/
	u32 fifo_lo;		/* lo 32bits of sender's FIFO addr	*/
	u32 sip;		/* Sender's IP Address			*/
	u32 tip;		/* IP Address of requested hw addr	*/
};
#endif

/* Network timeout */
#define ETH1394_TIMEOUT	100000

#endif /* __ETH1394_H */

--=-E+Puv10Uvw3B5xkkZJNr--




