Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <EB5BFDDF-022D-11D9-A6FA-003065DBFE3C@monsterbot.com>
From: john Galloway <jrg@monsterbot.com>
Subject: how do 1394 requests get timed out?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep  9 00:02:19 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I thought I'd ask this here rather than in the user list where
I have been posting this saga due to it being a bit low level.

Background is my iSight camera is not being recognized on my mini-itx
board while it works fine on a Dell PC running the same kernel. A FW
maxtor disk is seen on the mini-itx port just fine so it does work for
some devices.  The camera is bus powered while the disk is not,
So the first question is:
The ports are supposed to be fully powered as far as I know, but
if the camera is trying to draw more then the port wants, what
is going to happen?  I don't think this is an issue, but...

VIA EPIA min-itx 1Ghz C3 with onboard VT6307S - fails
Dell 4600 2.8Ghs P4 with Belkin (lucent chips I think) PCI card - works
both run
kernel 2.6.8.1
RH9 (with upgrades)

To try and track this down I added some more error reporting so
dmesg now has (with the camera plugged in on boot up)

[root@itx root]# dmesg |grep 1394
ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[5]  
MMIO=[de00a000-de00a7ff]  Max
Packet=[2048]
video1394: Installed video1394 module
ieee1394: raw1394: /dev/raw1394 device initialized
ieee1394: error while sending, packet->ack -4 from node 65472 
(packet->tcode 4)
ieee1394: error while sending, packet->ack -4 from node 65472 
(packet->tcode 4)
ieee1394: error while sending, packet->ack -4 from node 65472 
(packet->tcode 4)
ieee1394: Error parsing configrom ( csr: ce82c000 error: -11) for node 
0-00:1023
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[004063500000c02d]
ieee1394: unsolicited response packet received - no tlabel match

The -4 in packet->ack is a ACKX_TIMEOUT reported in 
ieeee1394_transactions.c
hpsb_packet_success, that gets mapped into an EAGAIN (-11) by the time 
it
bubbles up to the return of csr1212_parse_csr and reported as the parse 
error
in nodemgr_node_scan_one in nodemgr.c .  All of which is due to trying 
to
read the block length from the configROM (the first thing it tries to 
get).

So the read packet times out without the desired device response. Who 
times this out?
The chip?  The kernel?  Is it settable?  (I don't know really anything 
about
I/O flow here, I just started poking around in the driver.  I have lots 
of system
dev experience but am new to the linux kernel)

The unsolicited response packet seems a bit of a coincidence, maybe this
is the long lost real response, whose matching request (tlabel?) is no
longer in the queue since it timed out?

I tired verbose debugging but that has way to high a ratio of data to 
infoormation
so I don't know what all that means (but requests are going on, but 
maybe
always just one out of sync?? rqst, timeout, response, rqst, timeout, 
response?)

Suggestions?  as always TIA.
   -jrg




