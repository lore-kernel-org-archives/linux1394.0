From: Jody McIntyre <scjody@modernduck.com>
Subject: Nosy reporting "unknown phy packet" apparently in error
Message-ID: <20050209222235.GH16141@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 14:24:30 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hogsberg@users.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Nosy is reporting "unknown phy packet" for a bunch of read responses.
Has anyone seen anything like this?  Suggestions on what could be wrong?
I have tried several devices, cables, and topologies.

A sample run with kernel messages plus dump output mixed together is
below.  Topology: pcilynx <--> sbp2 disk <--> ohci1394.  As you can see,
the response packets are received correctly by the ohci1394 card but
nosy gets them wrong.

Both the pcilynx and the ohci1394 card are in the same machine.

ieee1394: send packet 400: ffc14d40 ffc2ffff f00004a8
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=19, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x13 ack=0x12 spd=2 data=0x00000000 ctx=0
917337  dest=0xffc1, tl=0x13, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff00004a8, crc=0xd242105b, ack_pending

ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00009451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=31
ieee1394: received packet: ffc24d60 ffc10000 00000000 00000029
917852  unknown phy packet:  ffff008f ffc2ffff f0000200]

ieee1394: send packet 400: ffc15140 ffc2ffff f00004ac
ohci1394: fw-host0: Inserting packet for node 0-01:1023, tlabel=20, tcode=0x4, speed=2
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008052
ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0x14 ack=0x12 spd=2 data=0x00000000 ctx=0
158087  dest=0xffc1, tl=0x14, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff00004ac, crc=0xf2054259, ack_pending

ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt status=0x00009451
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 1 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=33
ieee1394: received packet: ffc25160 ffc10000 00000000 00000000
158569  unknown phy packet:  ffff008f ffc2ffff f0000200]


Thanks for any suggestions :)
Jody



