Message-ID: <3DCD1957.8080506@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: cycle master
References: <001e01c284f0$b8dc2d90$4b481280@ai.sri.com> <1036639121.3238.12.camel@kino.dennedy.org>
Content-Type: multipart/mixed;
 boundary="------------030909060205060402030301"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  9 06:20:01 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------030909060205060402030301
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Dennedy wrote:
> ... and kindly
> request a pcilynx developer (Manfred?) make the small fix to fix it.

OK. Here comes the patch...
It is a reworked version of Kurt's patch from Oct 23th.
Unfortunately I cannot do very much testing, because I now have only 
remote (ssh) access to my PC with the attached 1394 network and 
therefore cannot do plug and play (but at least loading the driver and 
doing bus resets works). I will test it more on Monday.

A few comments:
That bus reset and force_root stuff is not really ohci or pcilynx 
specific, because the phy-link interface is defined in IEEE 1394, not in 
the pcilynx or ohci specification. Therefore the implementations in 
pcilynx.c and ohci.c are very similar. If we make the lowlevel drivers 
export the get_phy_reg and set_phy_reg functions, we could in fact move 
that code from the lowlevel drivers into the core.
The only main difference is, that -- according to the ohci specification 
-- ohci cards always support the extended (1394a) phy register map. 
Therefore on ohci it is always possible to do short busresets and there 
is no need to fall back to long bus resets.

I think, that if we introduce a function that sets the root hold-off bit 
before initiating the bus reset, then it should also be possible to 
clear the root hold-off bit before initiating the bus reset.
Therefore I extended enum reset_types. We now can do these types of resets:
LONG_RESET_FORCE_ROOT, SHORT_RESET_FORCE_ROOT: Perform a long/short bus 
reset and set the force_root flag before.
LONG_RESET_NO_FORCE_ROOT, SHORT_RESET_NO_FORCE_ROOT: Perform a 
long/short bus reset and clear the force_root flag before.
LONG_RESET, SHORT_RESET: Perform a long/short bus reset without changing 
the force_root flag before.
And if a short reset is not possible (because of an old 1394-1995 phy), 
I think, we should always automatically fall back to a long reset.

I removed the attempt_root module parameter from ohci1394.c, because, I 
think, if we need that, we should now make that a parameter of the core 
driver.

One weird thing: In the pcilynx driver the function get_phy_reg can 
return an error code, while in the ohci driver that function always 
succeeds. Is this correct? I rather think, that is a bug (some missing 
error checking).

And one last comment: I think, that solution should work, but it is no 
good solution. IMHO the selection of the root is the job of the bus 
manager (or the IRM, if there is no bus manager). Therefore, we should 
check, if we are really responsible for doing that. Then we should not 
always select ourselves for the root but use an algorithm according to 
the 1394 specification. Then we should send a phy configuration packet, 
that makes the selected root set its force_root flag and all other nodes 
clear it. And then we should (depending on wether we are the selected 
node ourselves or not) do a SHORT_RESET_FORCE_ROOT or a 
SHORT_RESET_NO_FORCE_ROOT.

As mentioned above, I was not able to do much testing yet, but I think 
you can safely apply that patch. If I find a bug, you will receive a 
bugfix at the beginning of the next week.

Manfred

--------------030909060205060402030301
Content-Type: text/plain; name="force_root.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="force_root.diff"

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c
+++ .svn/tmp/ieee1394_core.c.63084.00001.tmp	Sat Nov  9 14:07:23 2002
@@ -378,6 +378,7 @@
                         /* selfid stage did not complete without error */
                         HPSB_NOTICE("Error in SelfID stage, resetting");
 			host->in_bus_reset = 0;
+			/* this should work from ohci1394 now... */
                         hpsb_reset_bus(host, LONG_RESET);
                         return;
                 } else {
@@ -403,7 +404,6 @@
                 host->is_irm = 0;
         }
 
-        host->reset_retries = 0;
         if (isroot) {
 		host->driver->devctl(host, ACT_CYCLE_MASTER, 1);
 		host->is_cycmst = 1;
@@ -411,6 +411,32 @@
 	atomic_inc(&host->generation);
 	host->in_bus_reset = 0;
         highlevel_host_reset(host);
+
+        /* check for common cycle master error */
+        hpsb_check_cycle_master(host);
+}
+
+
+void hpsb_check_cycle_master(struct hpsb_host *host)
+{
+        HPSB_INFO("Checking for host IRM cycle master");
+  
+  /* check if host is IRM and not ROOT */
+        if (host->is_irm && !host->is_root) {
+                HPSB_NOTICE("Host IRM is not root, resetting");
+                if (host->reset_retries++ < 4) {
+	                /* selfid stage did not yield valid cycle master */
+	                hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
+	        } else {
+	                host->reset_retries = 0;
+	                HPSB_NOTICE("Stopping out-of-control reset loop");
+	                HPSB_NOTICE("Warning - Cycle Master not set correctly");
+	        }
+                return;
+        }
+
+        host->reset_retries = 0;
+        HPSB_INFO("Valid cycle master found");
 }
 
 
@@ -1215,6 +1241,7 @@
 EXPORT_SYMBOL(hpsb_bus_reset);
 EXPORT_SYMBOL(hpsb_selfid_received);
 EXPORT_SYMBOL(hpsb_selfid_complete);
+EXPORT_SYMBOL(hpsb_check_cycle_master);
 EXPORT_SYMBOL(hpsb_packet_sent);
 EXPORT_SYMBOL(hpsb_packet_received);
 EXPORT_SYMBOL(ieee1394_register_chardev);
Index: ohci1394.c
===================================================================
--- ohci1394.c
+++ .svn/tmp/ohci1394.c.63084.00001.tmp	Sat Nov  9 14:07:23 2002
@@ -38,6 +38,7 @@
  *
  * Known bugs:
  * . devctl BUS_RESET arg confusion (reset type or root holdoff?)
+ *   added LONG_RESET_ROOT and SHORT_RESET_ROOT for root holdoff --kk
  */
 
 /* 
@@ -75,6 +76,10 @@
  *  . Updated to 2.4.x module scheme (PCI aswell)
  *  . Removed procfs support since it trashes random mem
  *  . Config ROM generation
+ *
+ * Manfred Weihs <weihs@ict.tuwien.ac.at>
+ *  . Reworked code for initiating bus resets
+ *    (long, short, with or without hold-off)
  */
 
 #include <linux/config.h>
@@ -158,10 +163,6 @@
 	"$Rev$ Ben Collins <bcollins@debian.org>";
 
 /* Module Parameters */
-MODULE_PARM(attempt_root,"i");
-MODULE_PARM_DESC(attempt_root, "Attempt to make the host root (default = 0).");
-static int attempt_root = 0;
-
 MODULE_PARM(phys_dma,"i");
 MODULE_PARM_DESC(phys_dma, "Enable physical dma (default = 1).");
 static int phys_dma = 1;
@@ -341,8 +342,6 @@
 
 	DBGMSG(ohci->id, "SelfID complete");
 
-	hpsb_selfid_complete(host, phyid, isroot);
-
 	return;
 }
 
@@ -846,12 +845,57 @@
 	struct ti_ohci *ohci = host->hostdata;
 	int retval = 0;
 	unsigned long flags;
+	int phy_reg;
 
 	switch (cmd) {
 	case RESET_BUS:
-		DBGMSG(ohci->id, "devctl: Bus reset requested%s",
-		       attempt_root ? " and attempting to become root" : "");
-		set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
+		switch (arg) {
+		case SHORT_RESET:
+			phy_reg = get_phy_reg(ohci, 5);
+			phy_reg |= 0x40;
+			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
+			break;
+		case LONG_RESET:
+			phy_reg = get_phy_reg(ohci, 1);
+			phy_reg |= 0x40;
+			set_phy_reg(ohci, 1, phy_reg); /* set IBR */
+			break;
+		case SHORT_RESET_NO_FORCE_ROOT:
+			phy_reg = get_phy_reg(ohci, 1);
+			if (phy_reg & 0x80) {
+				phy_reg &= ~0x80;
+				set_phy_reg(ohci, 1, phy_reg); /* clear RHB */
+			}
+
+			phy_reg = get_phy_reg(ohci, 5);
+			phy_reg |= 0x40;
+			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
+			break;
+		case LONG_RESET_NO_FORCE_ROOT:
+			phy_reg = get_phy_reg(ohci, 1);
+			phy_reg &= ~0x80;
+			phy_reg |= 0x40;
+			set_phy_reg(ohci, 1, phy_reg); /* clear RHB, set IBR */
+			break;
+		case SHORT_RESET_FORCE_ROOT:
+			phy_reg = get_phy_reg(ohci, 1);
+			if (!(phy_reg & 0x80)) {
+				phy_reg |= 0x80;
+				set_phy_reg(ohci, 1, phy_reg); /* set RHB */
+			}
+
+			phy_reg = get_phy_reg(ohci, 5);
+			phy_reg |= 0x40;
+			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
+			break;
+		case LONG_RESET_FORCE_ROOT:
+			phy_reg = get_phy_reg(ohci, 1);
+			phy_reg |= 0xc0;
+			set_phy_reg(ohci, 1, phy_reg); /* set RHB and IBR */
+			break;
+		default:
+			retval = -1;
+		}
 		break;
 
 	case GET_CYCLE_COUNTER:
@@ -1800,9 +1844,7 @@
   		}
 		spin_unlock_irqrestore(&ohci->event_lock, flags);
 		if (!host->in_bus_reset) {
-			DBGMSG(ohci->id, "irq_handler: Bus reset requested%s",
-			      (attempt_root) ? " and attempting to become root"
-			       : "");
+			DBGMSG(ohci->id, "irq_handler: Bus reset requested");
 
 			/* Subsystem call */
 			hpsb_bus_reset(ohci->host);
@@ -1873,6 +1915,7 @@
 		event &= ~OHCI1394_isochTx;
 	}
 	if (event & OHCI1394_selfIDComplete) {
+	        int selfid_ok = 0;
 		if (host->in_bus_reset) {
 			node_id = reg_read(ohci, OHCI1394_NodeID); 
 
@@ -1894,6 +1937,7 @@
 
 				handle_selfid(ohci, host, 
 					      phyid, isroot);
+				selfid_ok = 1;
 			} else {
 				PRINT(KERN_ERR, ohci->id, 
 				      "SelfID interrupt received, but "
@@ -1942,6 +1986,10 @@
 		DBGMSG(ohci->id, "PhyReqFilter=%08x%08x\n",
 		       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
 		       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
+
+		/* issue the subsystem request */
+		if (selfid_ok)
+        		hpsb_selfid_complete(host, phyid, isroot);
 	}
 
 	/* Make sure we handle everything, just in case we accidentally
Index: ieee1394_core.h
===================================================================
--- ieee1394_core.h
+++ .svn/tmp/ieee1394_core.h.63084.00001.tmp	Sat Nov  9 14:07:23 2002
@@ -140,6 +140,12 @@
  */
 void hpsb_selfid_complete(struct hpsb_host *host, int phyid, int isroot);
 
+/* 
+ * Check bus reset results to find cycle master
+ */
+void hpsb_check_cycle_master(struct hpsb_host *host);
+
+
 /*
  * Notify core of sending a packet.  Ackcode is the ack code returned for async
  * transmits or ACKX_SEND_ERROR if the transmission failed completely; ACKX_NONE
Index: hosts.h
===================================================================
--- hosts.h
+++ .svn/tmp/hosts.h.63084.00001.tmp	Sat Nov  9 14:07:24 2002
@@ -134,7 +134,13 @@
 
         /* Short (arbitrated) reset -- only available on 1394a capable
            IEEE 1394 capable controllers */
-        SHORT_RESET
+        SHORT_RESET,
+
+	/* Variants, that set force_root before issueing the bus reset */
+	LONG_RESET_FORCE_ROOT, SHORT_RESET_FORCE_ROOT,
+
+	/* Variants, that clear force_root before issueing the bus reset */
+	LONG_RESET_NO_FORCE_ROOT, SHORT_RESET_NO_FORCE_ROOT
 };
 
 struct hpsb_host_driver {
Index: pcilynx.c
===================================================================
--- pcilynx.c
+++ .svn/tmp/pcilynx.c.63084.00001.tmp	Sat Nov  9 14:07:24 2002
@@ -19,6 +19,16 @@
  * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
  */
 
+/*
+ * Contributions:
+ *
+ * Manfred Weihs <weihs@ict.tuwien.ac.at>
+ *        reading bus info block (containing GUID) from serial 
+ *            eeprom via i2c and storing it in config ROM
+ *        Reworked code for initiating bus resets
+ *            (long, short, with or without hold-off)
+ */
+
 #include <linux/config.h>
 #include <linux/kernel.h>
 #include <linux/slab.h>
@@ -450,7 +460,7 @@
 
         if (host->in_bus_reset) return; /* in bus reset again */
 
-        if (isroot) reg_set_bits(lynx, LINK_CONTROL, LINK_CONTROL_CYCMASTER);
+        if (isroot) reg_set_bits(lynx, LINK_CONTROL, LINK_CONTROL_CYCMASTER); //FIXME: I do not think, we need this here
         reg_set_bits(lynx, LINK_CONTROL,
                      LINK_CONTROL_RCV_CMP_VALID | LINK_CONTROL_TX_ASYNC_EN
                      | LINK_CONTROL_RX_ASYNC_EN | LINK_CONTROL_CYCTIMEREN);
@@ -563,6 +573,7 @@
         struct hpsb_packet *packet;
 	LIST_HEAD(packet_list);
         unsigned long flags;
+	int phy_reg;
 
         switch (cmd) {
         case RESET_BUS:
@@ -571,21 +582,140 @@
                         break;
                 }
 
-                if (arg) {
-                        arg = 3 << 6;
-                } else {
-                        arg = 1 << 6;
-                }
+		switch (arg) {
+		case SHORT_RESET:
+			if (lynx->phyic.reg_1394a) {
+				phy_reg = get_phy_reg(lynx, 5);
+				if (phy_reg == -1) {
+					PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+					retval = -1;
+					break;
+				}
+				phy_reg |= 0x40;
+
+				PRINT(KERN_INFO, lynx->id, "resetting bus (short bus reset) on request");
+
+				lynx->selfid_size = -1;
+				lynx->phy_reg0 = -1;
+				set_phy_reg(lynx, 5, phy_reg); /* set ISBR */
+				break;
+			} else {
+				PRINT(KERN_INFO, lynx->id, "cannot do short bus reset, because of old phy");
+				/* fall through to long bus reset */
+			}
+		case LONG_RESET:
+			phy_reg = get_phy_reg(lynx, 1);
+			if (phy_reg == -1) {
+				PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+				retval = -1;
+				break;
+			}
+			phy_reg |= 0x40;
+
+			PRINT(KERN_INFO, lynx->id, "resetting bus (long bus reset) on request");
+
+			lynx->selfid_size = -1;
+			lynx->phy_reg0 = -1;
+			set_phy_reg(lynx, 1, phy_reg); /* clear RHB, set IBR */
+			break;
+		case SHORT_RESET_NO_FORCE_ROOT:
+			if (lynx->phyic.reg_1394a) {
+				phy_reg = get_phy_reg(lynx, 1);
+				if (phy_reg == -1) {
+					PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+					retval = -1;
+					break;
+				}
+				if (phy_reg & 0x80) {
+					phy_reg &= ~0x80;
+					set_phy_reg(lynx, 1, phy_reg); /* clear RHB */
+				}
+
+				phy_reg = get_phy_reg(lynx, 5);
+				if (phy_reg == -1) {
+					PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+					retval = -1;
+					break;
+				}
+				phy_reg |= 0x40;
+
+				PRINT(KERN_INFO, lynx->id, "resetting bus (short bus reset, no force_root) on request");
+
+				lynx->selfid_size = -1;
+				lynx->phy_reg0 = -1;
+				set_phy_reg(lynx, 5, phy_reg); /* set ISBR */
+				break;
+			} else {
+				PRINT(KERN_INFO, lynx->id, "cannot do short bus reset, because of old phy");
+				/* fall through to long bus reset */
+			}
+		case LONG_RESET_NO_FORCE_ROOT:
+			phy_reg = get_phy_reg(lynx, 1);
+			if (phy_reg == -1) {
+				PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+				retval = -1;
+				break;
+			}
+			phy_reg &= ~0x80;
+			phy_reg |= 0x40;
+
+			PRINT(KERN_INFO, lynx->id, "resetting bus (long bus reset, no force_root) on request");
+
+			lynx->selfid_size = -1;
+			lynx->phy_reg0 = -1;
+			set_phy_reg(lynx, 1, phy_reg); /* clear RHB, set IBR */
+			break;
+		case SHORT_RESET_FORCE_ROOT:
+			if (lynx->phyic.reg_1394a) {
+				phy_reg = get_phy_reg(lynx, 1);
+				if (phy_reg == -1) {
+					PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+					retval = -1;
+					break;
+				}
+				if (!(phy_reg & 0x80)) {
+					phy_reg |= 0x80;
+					set_phy_reg(lynx, 1, phy_reg); /* set RHB */
+				}
+
+				phy_reg = get_phy_reg(lynx, 5);
+				if (phy_reg == -1) {
+					PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+					retval = -1;
+					break;
+				}
+				phy_reg |= 0x40;
+
+				PRINT(KERN_INFO, lynx->id, "resetting bus (short bus reset, force_root set) on request");
+
+				lynx->selfid_size = -1;
+				lynx->phy_reg0 = -1;
+				set_phy_reg(lynx, 5, phy_reg); /* set ISBR */
+				break;
+			} else {
+				PRINT(KERN_INFO, lynx->id, "cannot do short bus reset, because of old phy");
+				/* fall through to long bus reset */
+			}
+		case LONG_RESET_FORCE_ROOT:
+			phy_reg = get_phy_reg(lynx, 1);
+			if (phy_reg == -1) {
+				PRINT(KERN_ERR, lynx->id, "cannot reset bus, because read phy reg failed");
+				retval = -1;
+				break;
+			}
+			phy_reg |= 0xc0;
+
+			PRINT(KERN_INFO, lynx->id, "resetting bus (long bus reset, force_root set) on request");
+
+			lynx->selfid_size = -1;
+			lynx->phy_reg0 = -1;
+			set_phy_reg(lynx, 1, phy_reg); /* set IBR and RHB */
+			break;
+		default:
+			PRINT(KERN_ERR, lynx->id, "unknown argument for reset_bus command %d", arg);
+			retval = -1;
+		}
 
-                retval = get_phy_reg(lynx, 1);
-                arg |= (retval == -1 ? 63 : retval);
-                retval = 0;
-
-                PRINT(KERN_INFO, lynx->id, "resetting bus on request");
-
-                lynx->selfid_size = -1;
-                lynx->phy_reg0 = -1;
-                set_phy_reg(lynx, 1, arg);
                 break;
 
         case GET_CYCLE_COUNTER:

--------------030909060205060402030301--




