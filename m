From: Humphrey Liu <hcliu@exavio.com>
Subject: Help on bring-up a host adapter based on TI TSB34AB22A
Message-id: <00b601c2c642$4c5f2440$d202a8c0@exaviohcliu>
MIME-version: 1.0
Content-type: multipart/alternative;
 boundary="Boundary_(ID_ogIfB5LE9XyDCW8cs98Pgw)"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 27 12:27:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Humphrey Liu <hcliu@exavio.com>

This is a multi-part message in MIME format.

--Boundary_(ID_ogIfB5LE9XyDCW8cs98Pgw)
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 7bit


Dear experts in linux1394,

I have been quite happy about Linux1394 until recently...  My company is building a dual-port 1394-OHCI host adapter, using TI TSB43AB22A 1394 Phy/Link controller.  While the card is quite happy under winXP, I can't make it work using Linux1394.  Could anyone kindly provide any possible recommendation/guess about the cause?

The following is the abstracted kernel dump from the new card (after selfID cycle and configROM access from 0xffff f000 0400 - 460).  As you may see, the problem was mainly due to the fact that the target wanted to request a block read from a non-existence 1394 address (0x310b3000).  I have no clue how this can happen.  When I used off-shelf host adapter from Adaptec, I don't see the similar problem.

Thank you in advance for any kindly advise!

Humphrey Liu

-----------------------------------------------------------------------------------------------------------------
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f10b9fec, s=6
Jan 27 00:47:33 SM-Server kernel: ieee1394: send packet 400: ffc10110 ffc0ffff f0030000 00080000 00000000 00000003
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for node 65473, tlabel=0, tcode=0x1, speed=2
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Waking transmit DMA ctx=0
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000001
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got reqTxComplete interrupt status=0x00008052
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet sent to node 1 tcode=0x1 tLabel=0x00 ack=0x12 spd=2 dataLength=8 ctx=0
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000020
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got RSPkt interrupt status=0x00008451
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x11 spd=2 tcode=0x2 length=16 ctx=1 tlabel=49
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1bd1000, s=3
Jan 27 00:47:33 SM-Server kernel: ieee1394: received packet: ffc00120 ffc10000 00000000
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000010
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got RQPkt interrupt status=0x00008452
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x12 spd=2 tcode=0x5 length=20 ctx=0 tlabel=49
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1bda000, s=4
Jan 27 00:47:33 SM-Server kernel: ieee1394: received packet: ffc00950 ffc10000 310b3000 00200000
Jan 27 00:47:33 SM-Server kernel: tc=5 src = ffc1, dest = ffc0, size=16
Jan 27 00:47:33 SM-Server kernel: about to call hl_read: s=ffc1, d=ffc0, addr=f88aa000f1bda000, size=32
Jan 27 00:47:33 SM-Server kernel: highlevel_read: s=fffe00000000, e=fffe00000020, nid=65473, buf=1, addr=310b3000, len=32, aclen=130
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1a03fec, s=4
Jan 27 00:47:33 SM-Server kernel: ieee1394: send packet 400: ffc10970 ffc07000 00000000 00000000
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for node 65473, tlabel=2, tcode=0x7, speed=2
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: cycleTimer: 2c6dcbf3 timeStamp: 0000e6dc
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Starting transmit DMA ctx=1
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000002
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got respTxComplete interrupt status=0x00008051
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet sent to node 1 tcode=0x7 tLabel=0x02 ack=0x11 spd=2 data=0x00000000 ctx=1
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000010
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got RQPkt interrupt status=0x00008452
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x12 spd=2 tcode=0x5 length=20 ctx=0 tlabel=49
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1bda000, s=4
Jan 27 00:47:33 SM-Server kernel: ieee1394: received packet: ffc00550 ffc10000 310b3000 00200000
Jan 27 00:47:33 SM-Server kernel: tc=5 src = ffc1, dest = ffc0, size=16
Jan 27 00:47:33 SM-Server kernel: about to call hl_read: s=ffc1, d=ffc0, addr=f88aa000f1bda000, size=32
Jan 27 00:47:33 SM-Server kernel: highlevel_read: s=fffe00000000, e=fffe00000020, nid=65473, buf=1, addr=310b3000, len=32, aclen=130
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1a03fec, s=4
Jan 27 00:47:33 SM-Server kernel: ieee1394: send packet 400: ffc10570 ffc07000 00000000 00000000
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for node 65473, tlabel=1, tcode=0x7, speed=2
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: cycleTimer: 2c6dd794 timeStamp: 0000e6dd
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Waking transmit DMA ctx=1
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000002
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got respTxComplete interrupt status=0x00008051
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet sent to node 1 tcode=0x7 tLabel=0x01 ack=0x11 spd=2 data=0x00000000 ctx=1
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000010
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got RQPkt interrupt status=0x00008452
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x12 spd=2 tcode=0x5 length=20 ctx=0 tlabel=49
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1bda000, s=4
Jan 27 00:47:33 SM-Server kernel: ieee1394: received packet: ffc00950 ffc10000 310b3000 00200000
Jan 27 00:47:33 SM-Server kernel: tc=5 src = ffc1, dest = ffc0, size=16
Jan 27 00:47:33 SM-Server kernel: about to call hl_read: s=ffc1, d=ffc0, addr=f88aa000f1bda000, size=32
Jan 27 00:47:33 SM-Server kernel: highlevel_read: s=fffe00000000, e=fffe00000020, nid=65473, buf=1, addr=310b3000, len=32, aclen=130
Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1a03fec, s=4
Jan 27 00:47:33 SM-Server kernel: ieee1394: send packet 400: ffc10970 ffc07000 00000000 00000000
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for node 65473, tlabel=2, tcode=0x7, speed=2
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: cycleTimer: 2c6de330 timeStamp: 0000e6de
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Waking transmit DMA ctx=1
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000002
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got respTxComplete interrupt status=0x00008051
Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet sent to node 1 tcode=0x7 tLabel=0x02 ack=0x11 spd=2 data=0x00000000 ctx=1
Jan 27 00:47:42 SM-Server kernel: ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
Jan 27 00:47:42 SM-Server kernel: ieee1394: sbp2: sbp2_login_device failed



--Boundary_(ID_ogIfB5LE9XyDCW8cs98Pgw)
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=Content-Type content="text/html; charset=iso-8859-1">
<META content="MSHTML 6.00.2719.2200" name=GENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=#ffffff>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV>
<DIV><FONT face=Arial size=2>Dear experts in linux1394,</FONT></DIV>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV>
<DIV><FONT face=Arial size=2>I have been quite happy about Linux1394 until 
recently...&nbsp; My company is building a dual-port 1394-OHCI host adapter, 
using TI TSB43AB22A 1394 Phy/Link controller.&nbsp; While the card is quite 
happy under winXP, I can't make it work using Linux1394.&nbsp; Could anyone 
kindly provide any possible recommendation/guess about the cause?</FONT></DIV>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV>
<DIV><FONT face=Arial size=2>The following is the abstracted kernel dump from 
the new card (after selfID cycle and configROM access from 0xffff f000 0400 - 
460).&nbsp; As you may see, the problem was mainly due to the fact that the 
target wanted to request a block read from a non-existence 1394&nbsp;address 
(0x310b3000).&nbsp; I have no clue how this can happen.&nbsp; When I used 
off-shelf host adapter from Adaptec, I don't see the similar 
problem.</FONT></DIV>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV>
<DIV><FONT face=Arial size=2>Thank you in advance for any kindly 
advise!</FONT></DIV>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV>
<DIV><FONT face=Arial size=2>Humphrey Liu</FONT></DIV>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV>
<DIV><FONT face=Arial 
size=2>-----------------------------------------------------------------------------------------------------------------</FONT></DIV>
<DIV><FONT face=Arial size=2>Jan 27 00:47:33 SM-Server kernel: HCLIU: in 
dump_1394, d=f10b9fec, s=6<BR>Jan 27 00:47:33 SM-Server kernel: ieee1394: send 
packet 400: ffc10110 ffc0ffff f0030000 00080000 00000000 00000003<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for node 65473, 
tlabel=0, tcode=0x1, speed=2<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: 
Waking transmit DMA ctx=0<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: 
IntEvent: 00000001<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got 
reqTxComplete interrupt status=0x00008052<BR>Jan 27 00:47:33 SM-Server kernel: 
ohci1394_2: Packet sent to node 1 tcode=0x1 tLabel=0x00 ack=0x12 spd=2 
dataLength=8 ctx=0<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 
00000020<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Got RSPkt interrupt 
status=0x00008451<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Single packet 
rcv'd<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet received from node 
1 ack=0x11 spd=2 tcode=0x2 length=16 ctx=1 tlabel=49<BR>Jan 27 00:47:33 
SM-Server kernel: HCLIU: in dump_1394, d=f1bd1000, s=3<BR>Jan 27 00:47:33 
SM-Server kernel: ieee1394: received packet: ffc00120 ffc10000 00000000<BR>Jan 
27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000010<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Got RQPkt interrupt status=0x00008452<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x12 spd=2 
tcode=0x5 length=20 ctx=0 tlabel=49<BR><FONT color=#ff0000><STRONG>Jan 27 
00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1bda000, s=4<BR>Jan 27 
00:47:33 SM-Server kernel: ieee1394: received packet: ffc00950 ffc10000 310b3000 
00200000<BR>Jan 27 00:47:33 SM-Server kernel: tc=5 src = ffc1, dest = ffc0, 
size=16<BR>Jan 27 00:47:33 SM-Server kernel: about to call hl_read: s=ffc1, 
d=ffc0, addr=f88aa000f1bda000, size=32<BR>Jan 27 00:47:33 SM-Server kernel: 
highlevel_read: s=fffe00000000, e=fffe00000020, nid=65473, buf=1, addr=310b3000, 
len=32, aclen=130<BR>Jan 27 00:47:33 SM-Server kernel: HCLIU: in dump_1394, 
d=f1a03fec, s=4<BR>Jan 27 00:47:33 SM-Server kernel: ieee1394: send packet 400: 
ffc10970 ffc07000 00000000 00000000<BR>Jan 27 00:47:33 SM-Server kernel: 
ohci1394_2: Inserting packet for node 65473, tlabel=2, tcode=0x7, speed=2<BR>Jan 
27 00:47:33 SM-Server kernel: ohci1394_2: cycleTimer: 2c6dcbf3 timeStamp: 
0000e6dc<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Starting transmit DMA 
ctx=1<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000002<BR>Jan 
27 00:47:33 SM-Server kernel: ohci1394_2: Got respTxComplete interrupt 
status=0x00008051<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Packet sent 
to node 1 tcode=0x7 tLabel=0x02 ack=0x11 spd=2 data=0x00000000 ctx=1<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000010<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Got RQPkt interrupt status=0x00008452<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x12 spd=2 
tcode=0x5 length=20 ctx=0 tlabel=49<BR>Jan 27 00:47:33 SM-Server kernel: HCLIU: 
in dump_1394, d=f1bda000, s=4<BR>Jan 27 00:47:33 SM-Server kernel: ieee1394: 
received packet: ffc00550 ffc10000 310b3000 00200000<BR>Jan 27 00:47:33 
SM-Server kernel: tc=5 src = ffc1, dest = ffc0, size=16<BR>Jan 27 00:47:33 
SM-Server kernel: about to call hl_read: s=ffc1, d=ffc0, addr=f88aa000f1bda000, 
size=32<BR>Jan 27 00:47:33 SM-Server kernel: highlevel_read: s=fffe00000000, 
e=fffe00000020, nid=65473, buf=1, addr=310b3000, len=32, aclen=130<BR>Jan 27 
00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1a03fec, s=4<BR>Jan 27 
00:47:33 SM-Server kernel: ieee1394: send packet 400: ffc10570 ffc07000 00000000 
00000000<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for 
node 65473, tlabel=1, tcode=0x7, speed=2<BR>Jan 27 00:47:33 SM-Server kernel: 
ohci1394_2: cycleTimer: 2c6dd794 timeStamp: 0000e6dd<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Waking transmit DMA ctx=1<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: IntEvent: 00000002<BR>Jan 27 00:47:33 SM-Server 
kernel: ohci1394_2: Got respTxComplete interrupt status=0x00008051<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: Packet sent to node 1 tcode=0x7 
tLabel=0x01 ack=0x11 spd=2 data=0x00000000</STRONG></FONT> ctx=1<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: IntEvent: 00000010<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Got RQPkt interrupt status=0x00008452<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: Single packet rcv'd<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Packet received from node 1 ack=0x12 spd=2 
tcode=0x5 length=20 ctx=0 tlabel=49<BR>Jan 27 00:47:33 SM-Server kernel: HCLIU: 
in dump_1394, d=f1bda000, s=4<BR>Jan 27 00:47:33 SM-Server kernel: ieee1394: 
received packet: ffc00950 ffc10000 310b3000 00200000<BR>Jan 27 00:47:33 
SM-Server kernel: tc=5 src = ffc1, dest = ffc0, size=16<BR>Jan 27 00:47:33 
SM-Server kernel: about to call hl_read: s=ffc1, d=ffc0, addr=f88aa000f1bda000, 
size=32<BR>Jan 27 00:47:33 SM-Server kernel: highlevel_read: s=fffe00000000, 
e=fffe00000020, nid=65473, buf=1, addr=310b3000, len=32, aclen=130<BR>Jan 27 
00:47:33 SM-Server kernel: HCLIU: in dump_1394, d=f1a03fec, s=4<BR>Jan 27 
00:47:33 SM-Server kernel: ieee1394: send packet 400: ffc10970 ffc07000 00000000 
00000000<BR>Jan 27 00:47:33 SM-Server kernel: ohci1394_2: Inserting packet for 
node 65473, tlabel=2, tcode=0x7, speed=2<BR>Jan 27 00:47:33 SM-Server kernel: 
ohci1394_2: cycleTimer: 2c6de330 timeStamp: 0000e6de<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: Waking transmit DMA ctx=1<BR>Jan 27 00:47:33 
SM-Server kernel: ohci1394_2: IntEvent: 00000002<BR>Jan 27 00:47:33 SM-Server 
kernel: ohci1394_2: Got respTxComplete interrupt status=0x00008051<BR>Jan 27 
00:47:33 SM-Server kernel: ohci1394_2: Packet sent to node 1 tcode=0x7 
tLabel=0x02 ack=0x11 spd=2 data=0x00000000 ctx=1<BR>Jan 27 00:47:42 SM-Server 
kernel: ieee1394: sbp2: Error logging into SBP-2 device - login timed-out<BR>Jan 
27 00:47:42 SM-Server kernel: ieee1394: sbp2: sbp2_login_device 
failed</FONT></DIV>
<DIV>&nbsp;</DIV>
<DIV><FONT face=Arial size=2></FONT>&nbsp;</DIV></BODY></HTML>

--Boundary_(ID_ogIfB5LE9XyDCW8cs98Pgw)--



