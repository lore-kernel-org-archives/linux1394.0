Message-ID: <41D097D4.7010408@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: A solution for bus resets
References: <41CD5915.7020105@s5r6.in-berlin.de>	<20041225.175334.74756984.ppercot@free.fr>	<41CF3A27.2000000@s5r6.in-berlin.de> <20041227.093040.66368488.ppercot@free.fr>
In-Reply-To: <20041227.093040.66368488.ppercot@free.fr>
Content-Type: multipart/mixed;
 boundary="------------030009060304090901040309"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 27 15:16:31 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Patrick Percot <ppercot@free.fr>

This is a multi-part message in MIME format.
--------------030009060304090901040309
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Patrick Percot wrote:
> Unsuccessful :
> 
> Dec 27 09:20:19 muaddib kernel: ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
> Dec 27 09:20:19 muaddib kernel: ACPI: PCI interrupt 0000:00:0e.0[A] -> GSI 9 (level, low) -> IRQ 9
> Dec 27 09:20:19 muaddib kernel: PCI: Setting latency timer of device 0000:00:0e.0 to 64
> Dec 27 09:20:19 muaddib kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[9]  MMIO=[e8004000-e80047ff]  Max Packet=[2048]
> Dec 27 09:20:19 muaddib kernel: sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
> Dec 27 09:20:19 muaddib kernel: ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0800460300f5c496]
> Dec 27 09:20:19 muaddib kernel: ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001a31200100029]
> Dec 27 09:20:19 muaddib kernel: ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> Dec 27 09:20:19 muaddib kernel: ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> Dec 27 09:20:19 muaddib kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> 
> Successful :
> 
> Dec 27 09:23:07 muaddib kernel: ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
> Dec 27 09:23:07 muaddib kernel: ACPI: PCI interrupt 0000:00:0e.0[A] -> GSI 9 (level, low) -> IRQ 9
> Dec 27 09:23:07 muaddib kernel: PCI: Setting latency timer of device 0000:00:0e.0 to 64
> Dec 27 09:23:07 muaddib kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[9]  MMIO=[e8004000-e80047ff]  Max Packet=[2048]
> Dec 27 09:23:07 muaddib kernel: sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
> Dec 27 09:23:07 muaddib kernel: ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001a31200100029]
> Dec 27 09:23:07 muaddib kernel: ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0800460300f5c496]
> Dec 27 09:23:07 muaddib kernel: ieee1394: nodemgr: specifier 609E, flags 4
> Dec 27 09:23:07 muaddib kernel: ieee1394: nodemgr: version 10483, flags C
> Dec 27 09:23:07 muaddib kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices

Sorry to bother you again, I should have thought on that earlier:

Could you also add an error check in the callback that fetches the ROM 
and a check of the size of the ROM? I attached patches for kernel 2.6 
and 2.4 although 2.6 is more interesting. I get for a correctly working 
HDD: info_length = 4, crc_length = 40, and for a CD-RW: info_length = 4, 
crc_length = 48. It should be 4 = info_length < crc_length <= 255. 
crc_length is the length of the whole ROM in quadlets.

The next step is to reconstruct the circumstances which lead to 
successful scanning of the drive give. Does it just need a bit more 
time? This could be easily found out with gscanbus. When you start it, 
gscanbus fetches the ROM without help of the nodemgr. Or does an 
additional bus reset help? (Another reset after the one which selects a 
new root node.) You can issue a reset with gscanbus or 1394commander.

What still puzzles me is why your additional pause helps in kernel 2.4 
but not in kernel 2.6. There are a number of differences between the old 
and new code of nodemgr but I discovered nothing relevant yet. Maybe 
kernel 2.6 does not really sit through this pause because the bus reset 
from irm_duties interrupts the sleeping function.
-- 
Stefan Richter
-=====-=-=-- ==-- ===--
http://arcgraph.de/sr/

--------------030009060304090901040309
Content-Type: text/x-patch;
 name="nodemgr_checks_26.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="nodemgr_checks_26.diff"

Index: nodemgr.c
===================================================================
--- nodemgr.c	(Revision 1241)
+++ nodemgr.c	(Arbeitskopie)
@@ -70,9 +70,13 @@
 		if (!ret)
 			break;
 
-		if (msleep_interruptible(334))
-			return -EINTR;
+		if (msleep_interruptible(334)) {
+			ret = -EINTR;
+			break;
+		}
 	}
+	if (ret)
+		HPSB_ERR("Error in nodemgr_bus_read: %d", ret);
 
 	return ret;
 }
@@ -1193,6 +1197,10 @@
 		kfree(ci);
 		return;
 	}
+	HPSB_DEBUG(NODE_BUS_FMT " info_length = %d, crc_length = %d",
+		   NODE_BUS_ARGS(host, nodeid),
+		   be32_to_cpu(csr->bus_info_data[0]) >> 24,
+		   be32_to_cpu(csr->bus_info_data[0]) >> 16 & 255);
 
 	if (csr->bus_info_data[1] != IEEE1394_BUSID_MAGIC) {
 		/* This isn't a 1394 device, but we let it slide. There

--------------030009060304090901040309
Content-Type: text/x-patch;
 name="nodemgr_checks_24.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="nodemgr_checks_24.diff"

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 1233)
+++ nodemgr.c	(working copy)
@@ -226,11 +226,16 @@
 			break;
 
 		set_current_state(TASK_INTERRUPTIBLE);
-		if (schedule_timeout (HZ/3))
-			return -1;
+		if (schedule_timeout (HZ/3)) {
+			ret = -1;
+			break;
+		}
 	}
 	*quad = be32_to_cpu(*quad);
 
+	if (ret)
+		HPSB_ERR("Error in nodemgr_read_quadlet: %d", ret);
+
 	return ret;
 }
 
@@ -1094,6 +1099,10 @@
 		return -1;
 	}
 
+	HPSB_DEBUG(NODE_BUS_FMT " info_length = %d, crc_length = %d",
+		   NODE_BUS_ARGS(host, nodeid), header_size,
+		   buffer[0] >> 16 & 255);
+
 	for (i = 1; i < buffer_length; i++, addr += 4) {
 		if (nodemgr_read_quadlet(host, nodeid, generation,
 					 addr, &buffer[i]) < 0) {

--------------030009060304090901040309--



