Message-ID: <e2e1047f041108000263d1089d@mail.gmail.com>
From: girish wadhwani <girish.wadh@gmail.com>
Reply-To: girish wadhwani <girish.wadh@gmail.com>
Subject: Nosy Missing Packets
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  8 00:25:00 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I am unable to see packets send out sent out by the root node using
nosy. I am running 2.6.8.1 with the subversion version of nosy. I
connected my pcilynx card to a ohci card. Another port of the ochi
card is connected to an M-Audio FW410. I see the read responses by the
410 but I don't see the requests going out. Any suggestions ?

-Girish 

236736  bus reset
236739  self id: phy_id=00, link active, gap_count=63, speed=S400
237065  self id: phy_id=02, link active, gap_count=63, speed=S400, irm
contender, initiator
485770  dest=0xffc2, tl=0x8, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x423d0f3, crc=0x713a6c8e, ack_complete
486775  dest=0xffc2, tl=0x9, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x31333934, crc=0x323eff4d, ack_complete
488378  dest=0xffc2, tl=0xa, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6481f2, crc=0xcf1c208c, ack_complete
489635  dest=0xffc2, tl=0xb, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0xd6c01, crc=0xecc685a5, ack_complete
490875  dest=0xffc2, tl=0xc, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x100afb38, crc=0xc6abee4, ack_complete
492395  dest=0xffc2, tl=0xd, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6d13e, crc=0xf958c519, ack_complete
493255  dest=0xffc2, tl=0xe, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0xc0083c0, crc=0x1165a582, ack_complete
494112  dest=0xffc2, tl=0xf, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x30007f5, crc=0xeb4c1a9a, ack_complete
495157  dest=0xffc2, tl=0x10, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x81000009, crc=0x5643a54f, ack_complete
496256  dest=0xffc2, tl=0x11, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x17010058, crc=0xa1ceeda9, ack_complete
497119  dest=0xffc2, tl=0x12, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x8100000c, crc=0x77ba8342, ack_complete
498262  dest=0xffc2, tl=0x13, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0xd1000001, crc=0x7b6e9ed4, ack_complete
499047  dest=0xffc2, tl=0x14, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x49362, crc=0x200a3b9b, ack_complete
500255  dest=0xffc2, tl=0x15, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x1200a02d, crc=0x39a89562, ack_complete
501137  dest=0xffc2, tl=0x16, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x13014001, crc=0x877967f1, ack_complete
502005  dest=0xffc2, tl=0x17, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x17010058, crc=0xfb8a3a03, ack_complete
502880  dest=0xffc2, tl=0x18, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x8100000d, crc=0x9db6e60b, ack_complete
503754  dest=0xffc2, tl=0x19, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x4073e, crc=0x15ffe03d, ack_complete
504630  dest=0xffc2, tl=0x1a, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x0, crc=0xe0cc8a14, ack_complete
505519  dest=0xffc2, tl=0x1b, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x0, crc=0xfbd2aca7, ack_complete
506670  dest=0xffc2, tl=0x1c, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x4d2d4155, crc=0xfd8e04ec, ack_complete
508006  dest=0xffc2, tl=0x1d, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x44494f00, crc=0x89871f46, ack_complete
508885  dest=0xffc2, tl=0x1e, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6746e, crc=0x2cdc7d87, ack_complete
509754  dest=0xffc2, tl=0x1f, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x0, crc=0x97aa366b, ack_complete
510627  dest=0xffc2, tl=0x20, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x0, crc=0xd5a574d4, ack_complete
511502  dest=0xffc2, tl=0x21, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x46572042, crc=0xac4a75f4, ack_complete
512392  dest=0xffc2, tl=0x22, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6f6f746c, crc=0xd6c2a6d9, ack_complete
513275  dest=0xffc2, tl=0x23, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6f616465, crc=0xf552645c, ack_complete
514509  dest=0xffc2, tl=0x24, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x72000000, crc=0xc9293dc6, ack_complete
515524  dest=0xffc2, tl=0x25, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6746e, crc=0x2aba5f4, ack_complete
516627  dest=0xffc2, tl=0x26, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x0, crc=0x8fe1a37e, ack_complete
517626  dest=0xffc2, tl=0x27, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x0, crc=0x94ff85cd, ack_complete
518502  dest=0xffc2, tl=0x28, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x46572042, crc=0x6fa566df, ack_complete
519388  dest=0xffc2, tl=0x29, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6f6f746c, crc=0x2311f894, ack_complete
520251  dest=0xffc2, tl=0x2a, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x6f616465, crc=0x36bd7777, ack_complete
521119  dest=0xffc2, tl=0x2b, rt=0x1, read_quadlet_response, pri=0x0,
src=0xffc0, complete, data=0x72000000, crc=0x5082f947, ack_complete
523403  dest=0xffc1, tl=0x7, retry_x, read_quadlet_request, pri=0x0,
src=0xffc2, offs=0xfffff0000400, crc=0x966cef05, no ack
856365  dest=0xffc1, tl=0x8, retry_x, read_quadlet_request, pri=0x0,
src=0xffc2, offs=0xfffff0000400, crc=0xfb2a1c4b, no ack
189313  dest=0xffc1, tl=0x9, retry_x, read_quadlet_request, pri=0x0,
src=0xffc2, offs=0xfffff0000400, crc=0xf0eaa6b9, no ack
524347  dest=0xffff, tl=0xa, retry_x, write_quadlet_request, pri=0x0,
src=0xffc2, offs=0xfffff0000234, data=0xc000001f, no ack
525114  phy config: set_root_id=02
110542  dest=0xffff, tl=0x1, retry_x, write_block_request, pri=0x0,
src=0xffc0, offs=0xffffc8029000,data_length=0x8, extended_tcode=0x0,
crc=0xb64516c6, data=[00000001 00020000] , crc=0x6da80663, no ack
904624  bus reset
904627  self id: phy_id=01, link active, gap_count=63, speed=S400, irm
contender, initiator
153591  dest=0xffc0, tl=0x2c, retry_x, read_quadlet_request, pri=0x0,
src=0xffc1, offs=0xfffff0000400, crc=0x80ab8ba9, no ack
486821  dest=0xffc0, tl=0x2d, retry_x, read_quadlet_request, pri=0x0,
src=0xffc1, offs=0xfffff0000400, crc=0x8b6b315b, no ack
819773  dest=0xffc0, tl=0x2e, retry_x, read_quadlet_request, pri=0x0,
src=0xffc1, offs=0xfffff0000400, crc=0x972afe4d, no ack
154824  dest=0xffff, tl=0xb, retry_x, write_quadlet_request, pri=0x0,
src=0xffc1, offs=0xfffff0000234, data=0xc000001f, no ack
155687  phy config: set_root_id=01



