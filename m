From: Willem Riede <l1394@riede.org>
Subject: gobbledigook in log from ieee1394 with kernel 2.5.50 on dual P3 SMP
Message-ID: <20021130214244.GZ3664@linnie.riede.org>
Reply-To: l1394@riede.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 30 13:43:02 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Folks,

I'm trying to get the OnStream FW-30 drive to work with the linux 2.5 kernels
(I maintain osst, the tape driver for this device class). Works on 2.4 kernels,
though I haven't tried the latest ieee1394 changes there.

Anyway, my test PC is a dual P3 SMP, BX chipset, NEC ieee1394 card.

Startup goes well, this shows up in the log:

Nov 30 15:25:10 fallguy kernel: ohci1394: $Rev: 601 $ Ben Collins <bcollins@debian.org>
Nov 30 15:25:10 fallguy kernel: ohci1394_0: Unexpected PCI resource length of 1000!
Nov 30 15:25:10 fallguy kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[5]  MMIO=[ffafa000-ffafa7ff]  Max Packet=[1024]
Nov 30 15:25:10 fallguy kernel: scsi2 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
Nov 30 15:25:10 fallguy kernel: $Rev: 601 $ James Goodwin <jamesg@filanet.com>
Nov 30 15:25:10 fallguy kernel: SBP-2 module load options:
Nov 30 15:25:10 fallguy kernel: - Max speed supported: S400
Nov 30 15:25:10 fallguy kernel: - Max sectors per I/O supported: 255
Nov 30 15:25:10 fallguy kernel: - Max outstanding commands supported: 8
Nov 30 15:25:11 fallguy kernel: - Max outstanding commands per lun supported: 1
Nov 30 15:25:11 fallguy kernel: - Serialized I/O (debug): no
Nov 30 15:25:11 fallguy kernel: - Exclusive login: yes

So I switch on the power to my Firewire tape drive, and get this gobbledigook:

Nov 30 15:47:37 fallguy kernel: <7394: conee13ive
Nov 30 15:47:37 fallguy kernel: 9ee1scket ri94: ceesc
Nov 30 15:47:37 fallguy kernel: 394: contentsecket received 394ee1394:scket receive394:ee13cket iv39ee1394:cke
Nov 30 15:47:37 fallguy kernel: 394: contensponse cket re
Nov 30 15:47:37 fallguy kernel: 39ee13sponse cket received 
Nov 30 15:47:37 fallguy kernel: <9ee13si
Nov 30 15:47:37 fallguy kernel: 394: ceespcived - np
Nov 30 15:47:37 fallguy kernel: 94: contenee1394:ived -
Nov 30 15:47:37 fallguy kernel: 394: ee1394:sp
Nov 30 15:47:37 fallguy kernel: 394: contents:ee1spoc
Nov 30 15:47:37 fallguy kernel: <394: coee1394:scket394: conee1394: usponi
Nov 30 15:47:37 fallguy kernel: 394ee1394: i
Nov 30 15:47:37 fallguy kernel: 94: cee1sponsei
Nov 30 15:47:37 fallguy kernel: 94: conckeive
Nov 30 15:47:37 fallguy kernel: <394: contents: ckeived -
Nov 30 15:47:37 fallguy kernel: <394: conee1394sp
Nov 30 15:47:37 fallguy kernel: <739ee1394: unckei
Nov 30 15:47:37 fallguy kernel: 394: conteee1394: uncived -
Nov 30 15:47:37 fallguy kernel: <7394: coee139spoived
Nov 30 15:47:37 fallguy kernel: <7394: contee139spoive
Nov 30 15:47:37 fallguy kernel: <7394: coeesponseckived -
[snip]
Nov 30 15:47:44 fallguy kernel: 394: contecket received 394:ee13ived - 
Nov 30 15:47:44 fallguy kernel: <9eespiv
Nov 30 15:47:44 fallguy kernel: 394: contentssckei
Nov 30 15:47:44 fallguy kernel: <394: 94: contents: ffc15d60 ffc00000 00000000 a42f3204
Nov 30 15:47:44 fallguy kernel: <94: contents: ffc15d60 ffc00000 00000000 a42f3204
Nov 30 15:47:44 fallguy kernel: <94: contents: ffc15d60 ffc00000 00000000 a42f3204
Nov 30 15:47:45 fallguy kernel: <794: contents: ffc15d60 ffc00000 00000000 a42f3204
Nov 30 15:47:45 fallguy kernel: <7394: contenteecki
Nov 30 15:47:45 fallguy kernel: 94: coee139cived - 
Nov 30 15:47:45 fallguy kernel: 394: conteckeived -
Nov 30 15:47:45 fallguy kernel: 394:ee1394: civ

And so on, it didn't stop, and in 25 minutes it produced 50,000 (!) log lines.
That's when I decided enough was enough and rebooted.

Suggestions, anyone? Thnaks, Willem Riede.



