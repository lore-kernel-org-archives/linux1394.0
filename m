Message-ID: <8ff066810606060319u54a58602r358c11e36f81172c@mail.gmail.com>
Date: Tue, 6 Jun 2006 11:19:28 +0100
From: "=?UTF-8?Q?Grzegorz_Ku=C5=9Bnierz?=" <koniu@sheket.org>
Sender: gkusnierz@gmail.com
Subject: Edirol FA-101: Iso Xmit 0 Context died
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to get Edirol FA-101 [1] Firewire Audio Interface to work with
my Thinkpad X31 [2] running Linux but I'm experiencing some very substantial
difficulties.



[ SYNOPSIS ]

ieee1394 subsys fails with:
ohci1394: fw-host0: Unrecoverable error!
ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[20649806] cmdptr[f000e2c3]
ohci1394: fw-host0: IT DMA error - OHCI error code 0x04



[ DESCRIPTION ]

Basically, I'm using libFreeBob [3] and SVN version of JACK [4] which now
includes FreeBob support. Everything compiles and starts fine but it's
extremely unstable.

When I run jackd with:
# jackd -R -v -dfreebob

It continues to run until any general load emerges (top -d0 is enough)
when it simply terminates. In dmesg I see:

ohci1394: fw-host0: Unrecoverable error!
ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[20649806] cmdptr[f000e2c3]
ohci1394: fw-host0: IT DMA error - OHCI error code 0x04

After that, I need to reload ieee1394 modules to be able to start jackd
again.



[ ATTEMPTS ]

Basing on info found in google I've tried the following:

- loading ohci1394 with phys_dma=0
- forcing firewire to use an exclusive irq

Also tested with kernels:

- 2.6.16 vanilla
- 2.6.16 vanilla + ieee1394 update patch [5]
- 2.6.16-beyond [6]

But none of those helped.

[ ADDITIONAL INFO ]

The system is a standard X31 laptop. The lspci output for firewire shows:

02:00.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394 Controller
(rev 02) (prog-if 10 [OHCI])
        Subsystem: IBM Unknown device 0533
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR+ FastB2B-
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=medium
>TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (500ns min, 1000ns max)
        Interrupt: pin C routed to IRQ 3
        Region 0: Memory at c0240000 (32-bit, non-prefetchable) [size=2K]
        Capabilities: [dc] Power Management version 2
                Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA
PME(D0+,D1-,D2-,D3hot+,D3cold+)
                Status: D0 PME-Enable- DSel=0 DScale=2 PME+



If you feel some more info would be helpful, please let me know. I have all
the time to do testing/debugging as needed and I'm desperate to get this
working (it'd make the most expensive paper weight in my possession)
therefore I'd appreciate any help and any piece of advice anyone is willing
to offer. This includes both fixing and debugging tips.

Thanks a lot.

koniu

ps. I would appreciate a CC as I'm not a subscriber. Thanks.



[ LINKS ]

 [1] http://www.rolandus.com/products/productdetails.aspx?ObjectId=702&ParentId=114
 [2] http://www.thinkwiki.org/wiki/Category:X31
 [3] http://freebob.sf.net
 [4] http://jackaudio.org/
 [5] http://freebob.sourceforge.net/index.php/Building_the_latest_IEEE1394_kernel_drivers_%282.6_only%29
 [6] http://iphitus.loudas.com/beyond.html



