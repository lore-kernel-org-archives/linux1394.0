From: Christian Iversen <chrivers@iversen-net.dk>
Subject: Re: My firewire card doesn't work. Is the chipset supported?
References: <200404011950.i31JobP7013219@einhorn.in-berlin.de>
In-Reply-To: <200404011950.i31JobP7013219@einhorn.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200404012254.11826.chrivers@iversen-net.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  1 12:54:03 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 01 April 2004 21:53, Stefan Richter wrote:
> On  1 Apr, Christian Iversen wrote:
> >> > I tried the very-latest snapshot of linux1394 with 2.6.4-rc3, with no
> >> > luck.
> >>
> >> The latest needs 2.6.5-rc2 or newer.
> >
> > Sorry, I *meant* 2.6.5-rc3 :)
>
> [...]
>
> > After this I recompiled the modules with "Excessive Debugging Output" on,
> > I thought that might help.
> >
> > For your reading pleasure(? ;), I have placed the entire output here:
> >
> > http://linux1394.flawless.dk/syslog
>
> Last lines from your log:
>
> Mar 31 22:59:00 boreas kernel: sbp2: $Rev$ Ben Collins
> <bcollins@debian.org> Mar 31 22:59:00 boreas kernel: scsi1 : SCSI emulation
> for IEEE-1394 SBP-2 Devices Mar 31 22:59:01 boreas kernel: ieee1394: send
> packet 400: ffc02d10 ffc1ffff f0030000 00080000 Mar 31 22:59:01 boreas
> kernel: ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=11,
> tcode=0x1, speed=2 Mar 31 22:59:01 boreas kernel: ohci1394: fw-host0:
> Waking transmit DMA ctx=0 Mar 31 22:59:01 boreas kernel: ohci1394:
> fw-host0: IntEvent: 00000001 Mar 31 22:59:01 boreas kernel: ohci1394:
> fw-host0: Got reqTxComplete interrupt status=0x00008012 Mar 31 22:59:01
> boreas kernel: ohci1394: fw-host0: IntEvent: 00000020 Mar 31 22:59:01
> boreas kernel: ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
> Mar 31 22:59:01 boreas kernel: ohci1394: fw-host0: Single packet rcv'd Mar
> 31 22:59:01 boreas kernel: ohci1394: fw-host0: Packet received from node 0
> ack=0x11 spd=2 tcode=0x2 length=16 ctx=0 tlabel=32 Mar 31 22:59:01 boreas
> kernel: ieee1394: received packet: ffc12d20 ffc00000 00000000 Mar 31
> 22:59:01 boreas kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0x1
> tLabel=0x0B ack=0x12 spd=0 dataLength=8 ctx=0
>
> This last sent packet is obviously the login request from sbp2.
> "ack=0x12" means the packet was accepted by the addressee and a
> response should follow later.
>
> Mar 31 22:59:16 boreas kernel: drivers/usb/input/hid-core.c: ctrl urb
> status -84 received Mar 31 22:59:21 boreas kernel: ieee1394: sbp2: Error
> logging into SBP-2 device - login timed-out Mar 31 22:59:21 boreas kernel:
> sbp2: probe of 0010b920001f617b-1 failed with error -16
>
> Why do you get the message from USB-HID 15 seconds after sbp2
> sent its login request?

Sorry, that's a broken usb keyboard spewing out those messages - it has 
nothing to do with my firewire card (it's not even the same controller). 

Can you help me in any other way?

-- 
Regards,
Christian Iversen



