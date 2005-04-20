Message-ID: <20050420131854.16839.qmail@web17109.mail.tpe.yahoo.com>
From: alexjoyee <alexjoyee@yahoo.com.tw>
Subject: question about 1394 webcam
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 20 06:20:23 2005
Content-Type: text/plain; charset=big5
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all, 
   I would like to use my iBot 1394 webcam on linux. I
use dvgrab and libdc to show image, but some error
message orrour as following: 

----------------------------------
[root@localhost examples]# ./dc1394_multiview
Unable to aquire a raw1394 handle
: No such file or directory
did you load the drivers?
: Illegal seek

Dmesg 

ohci1394: fw-host0: Inserting packet for node
0-63:1023, tlabel=3, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt
status=0x00008011
ohci1394: fw-host0: Packet sent to node 63 tcode=0x0
tLabel=0x03 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
ohci1394: fw-host0: IntEvent: 00000020
ohci1394: fw-host0: Got RSPkt interrupt
status=0x00008411
ohci1394: fw-host0: Single packet rcv'd
ohci1394: fw-host0: Packet received from node 0
ack=0x11 spd=0 tcode=0x2 length=16 ctx=0 tlabel=52
ieee1394: received packet: ffc10c20 ffc06000 00000000
ieee1394: unsolicited response packet received - no
tlabel match
ieee1394: contents: ffc10c20 ffc06000 00000000
8411d258
ieee1394: send packet 100: 01800000 fe7fffff
ohci1394: fw-host0: Inserting packet for node
0-00:0000, tlabel=0, tcode=0x0, speed=0
ohci1394: fw-host0: Waking transmit DMA ctx=0
ohci1394: fw-host0: IntEvent: 00000001
ohci1394: fw-host0: Got reqTxComplete interrupt
status=0x00008011
ohci1394: fw-host0: Packet sent to node 0 tcode=0xE
tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0


Could you tell how to do and let me be able to use my
1394webcam on linux??
Thanks 


_______________________________________________________________________
Yahoo!奇摩電子信箱
免費容量250MB，信件在多也不怕
http://tw.promo.yahoo.com/mail_new/index.html



