From: Jody McIntyre <linux1394@modernduck.com>
Subject: incorrect "unsolicited response packet received" on connection
Message-ID: <20050110173235.GU26167@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 10 09:33:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After connecting a device to my ohci1394 card, I receive a whole bunch
of "unsolicited response packet received" messages.  Inspection of the
packets reveals that they are _not_ unsolicited.  I added some debugging
to handle_packet_response() (patch below), which resulted in:

ieee1394: send packet 200: ffc19540 ffc0ffff f0000400
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=37, tcode=0x4, speed=1
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008032
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x25 ack=0x12 spd=1 data=0x00000000 ctx=0
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00008431
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=1 tcode=0x6 length=20 ctx=0 tlabel=41
ieee1394: received packet: ffc09460 ffc10000 00000000 ee5d0404
tlabel: 37, (data[1] >> 16): ffc1
ieee1394: unsolicited response packet received - no tlabel match
ieee1394: contents: ffc09460 ffc10000 00000000 ee5d0404

This shows that the inner part of skp_queue_walk() isn't even running.
(Note also that the tlabel printed by ohci1394 on receive is incorrect.)  

Has anyone else seen anything like this?  This is with r1241.

debugging patch:

--- ieee1394_core.c     (revision 1241)
+++ ieee1394_core.c     (working copy)
@@ -611,11 +611,14 @@
         unsigned long flags;

         tlabel = (data[0] >> 10) & 0x3f;
+       printk("tlabel: %d, (data[1] >> 16): %04x\n", tlabel, (data[1]
>> 16));

        spin_lock_irqsave(&host->pending_packet_queue.lock, flags);

        skb_queue_walk(&host->pending_packet_queue, skb) {
                packet = (struct hpsb_packet *)skb->data;
+               printk("packet->tlabel: %d, packet->node_id: %04x\n",
+                      packet->tlabel, packet->node_id);
                 if ((packet->tlabel == tlabel)
                     && (packet->node_id == (data[1] >> 16))){
                         break;




