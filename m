From: Jody McIntyre <linux1394@modernduck.com>
Subject: Re: Fw: [Bugme-new] [Bug 4004] New: kernel can't detect ipod
Message-ID: <20050112220546.GA25389@conscoop.ottawa.on.ca>
References: <20050111170416.GB17120@conscoop.ottawa.on.ca> <de010f22fa2cfa780aadb17d78adeb8a@localhost>
Mime-Version: 1.0
In-Reply-To: <de010f22fa2cfa780aadb17d78adeb8a@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 12 14:07:43 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Jan 12, 2005 at 01:57:20AM +0100, Stefan Richter wrote:
> 
> Strictly spoken, it tries to avoid a situation when devices are too 
> easily disturbed by bus resets _and_ nodemgr does not try hard enough 
> to fetch their config ROM. IOW, nodemgr does not re-try. /This/ is the 
> bug. But the iPod is not behaving correct either.

Sometimes nodemgr _can't_ fetch the config ROM due to the tlabel bug I
posted a few days ago.  But that's not strictly an IRM bug either.  I
changed the comment, but it's pretty vague now so I'm open to
suggestions.

> >Index: linux/drivers/ieee1394/pcilynx.c
> ...
> >@@ -2075,21 +2075,27 @@ static int __devinit add_card(struct pci
> 
> Hmm, those line numbers are strange, and indentation was lost.

The patch was on top of some pcilynx changes I'm working on.  It's now
on top of my -bk merge and nothing else.

Indentation on anything I added is per Documentation/CodingStyle.

> ieee1394_core.h is already included via nodemgr.h. BTW, there have 
> been growing a few redundant includes anyway. What is the coding 
> convention WRT redundancy of includes?

I don't think there is one.  IMO it's a good idea to explicitly include
files you use.  nodemgr.h could change down the road to not include
ieee1394_core.h.

> 
> >#include "ieee1394_transactions.h"
> >#include "highlevel.h"
> >@@ -1393,6 +1394,10 @@ static int nodemgr_do_irm_duties(struct {
> >	quadlet_t bc;
> >
> >+
> >+	if (hpsb_disable_irm)
> >+		return 1;
> >+
> >	/* if irm_id == -1 then there is no IRM on this bus */
> >	if (!host->is_irm || host->irm_id == (nodeid_t)-1)
> >		return 1;
> 
> The additional if+return is not necessary, because host->is_irm will 
> always be zero if IRM contention is disabled.

True.  I did that to be safe, and to make it clear that this code does
not run if IRM is disabled.  However, you're probably right, it doesn't
belong there.  Removed.

> 
> >@@ -1443,6 +1448,9 @@ static int nodemgr_check_irm_capability(
> >	quadlet_t bc;
> >	int status;
> >
> >+	if (hpsb_disable_irm)
> >+		return 0;
> >+
> >	if (host->is_irm)
> >		return 1;
> 
> Nope, do if (hpsb_disable_irm || host->is_irm) return 1 here.

Fixed.

> 
> >Index: linux/drivers/ieee1394/ohci1394.c
> 
> The code immediately before reg_write(ohci, OHCI1394_BusOptions, buf) 
> needs to be modified too.

Added.

> >Index: linux/drivers/ieee1394/ieee1394_core.c
> >@@ -611,11 +616,14 @@ static void handle_packet_response(struc
> >         unsigned long flags;
> >
> >         tlabel = (data[0] >> 10) & 0x3f;
> >+	printk("tlabel: %d, (data[1] >> 16): %04x\n", tlabel, (data[1] >> 
> >16));
> >
> >	spin_lock_irqsave(&host->pending_packet_queue.lock, flags);
> >
> >	skb_queue_walk(&host->pending_packet_queue, skb) {
> >		packet = (struct hpsb_packet *)skb->data;
> >+		printk("packet->tlabel: %d, packet->node_id: %04x\n",
> >+		       packet->tlabel, packet->node_id);
> >                 if ((packet->tlabel == tlabel)
> 
> It looks like these slipped in inadvertently.

Oops, removed.


> >@@ -1129,9 +1137,14 @@ static int __init ieee1394_init(void)
> >
> >	if (disable_nodemgr) {
> >		HPSB_INFO("nodemgr functionality disabled");
> >+		hpsb_disable_irm = 1; /* to be safe */
> >		return 0;
> >	}
> 
> I do not think this is desirable. Of course you are right that if we 
> disable nodemgr, the IRM is not fully operational anymore. However,
>  - nodemgr does not contain mandatory functionality AFAIU,
>  - nodemgr's IRM code is not fully compliant yet anyway,
>  - some video/audio people liked to disable nodemgr because they
>    did not need it, but they sure wanted to keep basic IRM
>    capability available on the local node.
> Therefore we should still contend for IRM even with disabled nodemgr.

I disagree.  Without nodemgr, we won't inform the other nodes of the
broadcast channel, which is mandatory for an ieee1394a IRM.  Therefore
we shouldn't contend for IRM if nodemgr is off.  I added a comment to
this effect.

> >@@ -1218,6 +1231,7 @@ EXPORT_SYMBOL(hpsb_selfid_received);
> >EXPORT_SYMBOL(hpsb_selfid_complete);
> >EXPORT_SYMBOL(hpsb_packet_sent);
> >EXPORT_SYMBOL(hpsb_packet_received);
> >+EXPORT_SYMBOL_GPL(hpsb_disable_irm);
> 
> Either this, or we extend struct hpsb_host and hpsb_alloc_host(). What 
> is the general opinion about export of symbols?

I don't see a way to access this information from ohci1394_pci_probe()
or pcilynx's add_card().  If you don't want to export it as a variable,
we could export a function that returns the value of the variable, but I
don't see why that's necessary.  Note that the symbol is preceded by
hpsb_ to avoid conflicts.

> Finally, I would like to hear opinions about the following idea: In 
> short, I would personally like if the short-term patch did not provide
>   "disable_irm: 0, 1 (default 0)"
> but rather
>   "bus_management_features: 1, 7 (default 7)"
> because such a parameter is less likely to become obsolete.
> [...]

That sounds both more complex to implement and more complex for the user.  
Even if disable_irm goes away in future, setting nonexistant parameters
on module insertion produces a warning only.

Anyway, here's a revised patch with the above fixes:


Adds a disable_irm option to ieee1394.ko which disables all Isochronous
Resource Manager functionality, useful to work around certain problems,
e.g. iPod detection.

Tested with ohci1394 and pcilynx with a 1394a-2000 compliant PHY.   I don't
have a pcilynx card with an older PHY but I expect the patch will work.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: linux/drivers/ieee1394/pcilynx.c
===================================================================
--- linux.orig/drivers/ieee1394/pcilynx.c	2005-01-12 09:48:01.000000000 -0500
+++ linux/drivers/ieee1394/pcilynx.c	2005-01-12 16:52:08.000000000 -0500
@@ -384,7 +384,8 @@ static quadlet_t generate_own_selfid(str
         lsid = 0x80400000 | ((phyreg[0] & 0xfc) << 22);
         lsid |= (phyreg[1] & 0x3f) << 16; /* gap count */
         lsid |= (phyreg[2] & 0xc0) << 8; /* max speed */
-        lsid |= (phyreg[6] & 0x01) << 11; /* contender (phy dependent) */
+	if (!hpsb_disable_irm)
+		lsid |= (phyreg[6] & 0x01) << 11; /* contender (phy dependent) */
         /* lsid |= 1 << 11; *//* set contender (hack) */
         lsid |= (phyreg[6] & 0x10) >> 3; /* initiated reset */
 
@@ -1779,21 +1780,27 @@ static int __devinit add_card(struct pci
                   | LINK_CONTROL_TX_ASYNC_EN | LINK_CONTROL_RX_ASYNC_EN
                   | LINK_CONTROL_RESET_TX    | LINK_CONTROL_RESET_RX);
 
-        if (!lynx->phyic.reg_1394a) {
-                /* attempt to enable contender bit -FIXME- would this work
-                 * elsewhere? */
-                reg_set_bits(lynx, GPIO_CTRL_A, 0x1);
-                reg_write(lynx, GPIO_DATA_BASE + 0x3c, 0x1);
-        } else {
-                /* set the contender and LCtrl bit in the extended PHY register
-                 * set. (Should check that bis 0,1,2 (=0xE0) is set
-                 * in register 2?)
-                 */
-                i = get_phy_reg(lynx, 4);
-                if (i != -1) set_phy_reg(lynx, 4, i | 0xc0);
-        }
-
-
+	if (!lynx->phyic.reg_1394a) {
+		if (!hpsb_disable_irm) {
+			/* attempt to enable contender bit -FIXME- would this
+			 * work elsewhere? */
+			reg_set_bits(lynx, GPIO_CTRL_A, 0x1);
+			reg_write(lynx, GPIO_DATA_BASE + 0x3c, 0x1);
+		}
+	} else {
+		/* set the contender (if appropriate) and LCtrl bit in the
+		 * extended PHY register set. (Should check that PHY_02_EXTENDED
+		 * is set in register 2?)
+		 */
+		i = get_phy_reg(lynx, 4);
+		i |= PHY_04_LCTRL;
+		if (hpsb_disable_irm)
+			i &= !PHY_04_CONTENDER;
+		else
+			i |= PHY_04_CONTENDER;
+		if (i != -1) set_phy_reg(lynx, 4, i);
+	}
+	
         if (!skip_eeprom)
         {
                 i2c_adapter = bit_ops;
Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c	2005-01-12 09:48:01.000000000 -0500
+++ linux/drivers/ieee1394/nodemgr.c	2005-01-12 10:14:43.000000000 -0500
@@ -24,6 +24,7 @@
 
 #include "ieee1394_types.h"
 #include "ieee1394.h"
+#include "ieee1394_core.h"
 #include "hosts.h"
 #include "ieee1394_transactions.h"
 #include "highlevel.h"
@@ -1443,7 +1444,7 @@ static int nodemgr_check_irm_capability(
 	quadlet_t bc;
 	int status;
 
-	if (host->is_irm)
+	if (hpsb_disable_irm || host->is_irm)
 		return 1;
 
 	status = hpsb_read(host, LOCAL_BUS | (host->irm_id),
Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c	2005-01-12 09:48:01.000000000 -0500
+++ linux/drivers/ieee1394/ohci1394.c	2005-01-12 10:43:16.000000000 -0500
@@ -482,7 +482,9 @@ static void ohci_initialize(struct ti_oh
 
 	/* Put some defaults to these undefined bus options */
 	buf = reg_read(ohci, OHCI1394_BusOptions);
-	buf |=  0xE0000000; /* Enable IRMC, CMC and ISC */
+	buf |=  0x60000000; /* Enable CMC and ISC */
+	if (!hpsb_disable_irm)
+		buf |=  0x80000000; /* Enable IRMC */
 	buf &= ~0x00ff0000; /* XXX: Set cyc_clk_acc to zero for now */
 	buf &= ~0x18000000; /* Disable PMC and BMC */
 	reg_write(ohci, OHCI1394_BusOptions, buf);
@@ -497,10 +499,12 @@ static void ohci_initialize(struct ti_oh
 	reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);
 
 	/* Enable cycle timer and cycle master and set the IRM
-	 * contender bit in our self ID packets. */
-	reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_CycleTimerEnable |
+	 * contender bit in our self ID packets if appropriate. */
+	reg_write(ohci, OHCI1394_LinkControlSet,
+		  OHCI1394_LinkControl_CycleTimerEnable |
 		  OHCI1394_LinkControl_CycleMaster);
-	set_phy_reg_mask(ohci, 4, 0xc0);
+	set_phy_reg_mask(ohci, 4, PHY_04_LCTRL &
+			 (hpsb_disable_irm ? 0 : PHY_04_CONTENDER));
 
 	/* Set up self-id dma buffer */
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->selfid_buf_bus);
Index: linux/drivers/ieee1394/ieee1394.h
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394.h	2005-01-12 09:48:01.000000000 -0500
+++ linux/drivers/ieee1394/ieee1394.h	2005-01-12 09:48:27.000000000 -0500
@@ -77,6 +77,30 @@ extern const char *hpsb_speedto_str[];
 #define SELFID_PORT_NONE         0x0
 
 
+/* 1394a PHY bitmasks */
+#define PHY_00_PHYSICAL_ID       0xFC
+#define PHY_00_R                 0x02 /* Root */
+#define PHY_00_PS                0x01 /* Power Status*/
+#define PHY_01_RHB               0x80 /* Root Hold-Off */
+#define PHY_01_IBR               0x80 /* Initiate Bus Reset */
+#define PHY_01_GAP_COUNT         0x3F
+#define PHY_02_EXTENDED          0xE0 /* 0x7 for 1394a-compliant PHY */
+#define PHY_02_TOTAL_PORTS       0x1F
+#define PHY_03_MAX_SPEED         0xE0
+#define PHY_03_DELAY             0x0F
+#define PHY_04_LCTRL             0x80 /* Link Active Report Control */
+#define PHY_04_CONTENDER         0x40
+#define PHY_04_JITTER            0x38
+#define PHY_04_PWR_CLASS         0x07 /* Power Class */
+#define PHY_05_WATCHDOG          0x80
+#define PHY_05_ISBR              0x40 /* Initiate Short Bus Reset */
+#define PHY_05_LOOP              0x20 /* Loop Detect */
+#define PHY_05_PWR_FAIL          0x10 /* Cable Power Failure Detect */
+#define PHY_05_TIMEOUT           0x08 /* Arbitration State Machine Timeout */
+#define PHY_05_PORT_EVENT        0x04 /* Port Event Detect */
+#define PHY_05_ENAB_ACCEL        0x02 /* Enable Arbitration Acceleration */
+#define PHY_05_ENAB_MULTI        0x01 /* Ena. Multispeed Packet Concatenation */
+
 #include <asm/byteorder.h>
 
 #ifdef __BIG_ENDIAN_BITFIELD
Index: linux/drivers/ieee1394/ieee1394_core.h
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.h	2005-01-12 09:48:01.000000000 -0500
+++ linux/drivers/ieee1394/ieee1394_core.h	2005-01-12 09:48:27.000000000 -0500
@@ -218,6 +218,7 @@ static inline unsigned char ieee1394_fil
 	return file->f_dentry->d_inode->i_cindex;
 }
 
+extern int hpsb_disable_irm;
 
 /* Our sysfs bus entry */
 extern struct bus_type ieee1394_bus_type;
Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c	2005-01-12 09:48:01.000000000 -0500
+++ linux/drivers/ieee1394/ieee1394_core.c	2005-01-12 16:56:40.000000000 -0500
@@ -56,6 +56,12 @@ static int disable_nodemgr = 0;
 module_param(disable_nodemgr, int, 0444);
 MODULE_PARM_DESC(disable_nodemgr, "Disable nodemgr functionality.");
 
+/* Disable Isochronous Resource Manager functionality */
+int hpsb_disable_irm = 0;
+module_param_named(disable_irm, hpsb_disable_irm, bool, 0);
+MODULE_PARM_DESC(disable_irm,
+		 "Disable Isochronous Resource Manager functionality.");
+
 /* We are GPL, so treat us special */
 MODULE_LICENSE("GPL");
 
@@ -1128,10 +1134,19 @@ static int __init ieee1394_init(void)
 	}
 
 	if (disable_nodemgr) {
-		HPSB_INFO("nodemgr functionality disabled");
+		HPSB_INFO("nodemgr and IRM functionality disabled");
+		/* We shouldn't contend for IRM with nodemgr disabled, since
+		   nodemgr implements functionality required of ieee1394a-2000
+		   IRMs */
+		hpsb_disable_irm = 1;
+                      
 		return 0;
 	}
 
+	if (hpsb_disable_irm) {
+		HPSB_INFO("IRM functionality disabled");
+	}
+
 	ret = init_ieee1394_nodemgr();
 	if (ret < 0) {
 		HPSB_INFO("init nodemgr failed");
@@ -1218,6 +1233,7 @@ EXPORT_SYMBOL(hpsb_selfid_received);
 EXPORT_SYMBOL(hpsb_selfid_complete);
 EXPORT_SYMBOL(hpsb_packet_sent);
 EXPORT_SYMBOL(hpsb_packet_received);
+EXPORT_SYMBOL_GPL(hpsb_disable_irm);
 
 /** ieee1394_transactions.c **/
 EXPORT_SYMBOL(hpsb_get_tlabel);



