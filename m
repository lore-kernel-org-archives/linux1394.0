Message-Id: <200210201251.g9KCoww5029545@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
In-Reply-To: <E1839rI-0003q9-00@zachery.phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 05:52:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

sbp2.c: In function `sbp2_agent_reset':
sbp2.c:1865: initializer element is not constant

Here is what appeases gcc 2.95.3:

@@ -1860,8 +1860,9 @@
 static int sbp2_agent_reset(struct sbp2scsi_host_info *hi, struct scsi_id_instance_data *scsi_id, u32 flags) 
 {
        struct hpsb_packet *packet;
-       static quadlet_t data = ntohl(SBP2_AGENT_RESET_DATA)
+       static quadlet_t data;
 
+       data = ntohl(SBP2_AGENT_RESET_DATA);
        SBP2_DEBUG("sbp2_agent_reset");


I made just 2 tests with kernel 2.4.19 + ieee1394-623 and the
above modification.

*Test 1*

- insert OHCI cardbus card without attached devices (OK)
- run cat /proc/bus/ieee1394/devices, testlibraw, gscanbus (OK)
- plug in cable with some devices that are already powered up:
  OHCI card - Firewire hub - three different SBP-2 devices
- sbp2 loads, but I didn't test it
- gscanbus fails to show the full topology, it displays just one
  '?' device. I have seen this before with that topology
  (sometimes, but not every time, and never with one devices
  less than these 5 --- no matter which of them is omitted)
- cat /proc/bus/ieee1394/devices -> hangs!
- quit gscanbus (maybe already before issuing cat), unload sbp2
  and raw1394 (seemed to work, but I'm not sure right now)
- cannot unload OHCI driver because it is busy (forced reboot)


* Test 2*

- power up 2 SBP-2 devices and daisy-chain them with the OHCI
  card, then insert the card
- drivers load fine, cat /proc/bus/ieee1394/devices, testlibraw,
  gscanbus are all OK
- plug the Firewire hub behind the 2nd SBP-2 device, all OK
- plug the 3rd SBP-2 device behind the hub, still all OK
- copy files from an IDE disk and from SBP-2 device #2 to the
  SBP-2 device #3 (OK)
- umount, unload modules (OK)

I'll do more tests with the hub and performance comparisons
between the old and new sbp2 driver as time permits. I'm also
curious if all these nasty null pointer dereferences in nodemgr
are gone now, which I often saw with various ieee1394 revisions
up to the last rev tested before 623, which was 579.
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/




