Message-ID: <438E06CA.9080106@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost>
In-Reply-To: <20051130191603.GA2891@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 12:11:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote:
> On Wed, Nov 30, 2005 at 09:42:57AM +0100, Stefan Richter wrote:
...
> [root@ 17:45:02]# ls /sys/bus/ieee1394/devices/*/bus_options
> /sys/bus/ieee1394/devices/000393fffecde4c4/bus_options
> /sys/bus/ieee1394/devices/0030ffa046010cd5/bus_options
> 
> [root@ 17:47:32]# cat /sys/bus/ieee1394/devices/*/bus_options
> IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3) LSPD(2) MAX_REC(2048) MAX_ROM(2) CYC_CLK_ACC(100)
> IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)

Good. The disk reports it is not isochronous capable (ISC = 0). 
Therefore we can conditionally write the broadcast channel based on this 
flag.

> And the solution so far does not seem to be stable: An hour ago I
> switched on the Firewire disk, and /dev/sda was not created, IIRC
> (hal/hotplug problem?). 

So many different things can go wrong, in nodemgr as well as in sbp2 or 
later in scsi_mod or sd_mod. What is relevant for the 2.6.14 specific 
regression is that your tests confirmed with high certainty that the 
broadcast channel stuff is causing the "error parsing configrom".

> After this failure I rebooted the computer about 3 times, each instance
> with no probs as to the SCSI disk getting recognised by the system ..
> 
> BTW:
> 
> Today I remembered again that the whole SCSI disk in its case fell
> down from my table, about 70 cm (not a yard) high, on a thick,
> relatively soft carpet on the floor. This happened about 6 months
> ago. Nothing broke, as far as I can say, and the disk still worked
> even after that leap from my desk ... but who knows ...

 From the picture that you made of the board I take it that it is a 2.5" 
drive. These are built to survive such drops, unless it was still 
spinning. However if the drop had caused a defect, it would have most 
likely been noticable immediately after the drop.

> When I slowly turn this disk in my hand - after having switched it off
>  .. :) - all I hear is a soft, very faint and single click: The sound
> of the arm, one of the platters?

Such sounds are normal.

>  ... But as I wrote: Usually no bigger
> problems so far that I'd knew about after this leap ...
> 
> Except:
> If I recall correctly it was *sometimes* a problem, from the beginning
> after I hooked this disk to this Powerbook (about 11 months ago) to get
> it recognised by the system .. but usually I fixed this by unloading
> and reloading sg, scsi_mod, ieee1394, sbp2, sd_mod, ohci_hcd, ohci1394
> etc.

I have a few different devices here and from time to time I too get 
random failures to recognize them in ieee1394, log in into them in sbp2, 
or perform the SCSI inquiry, with varying frequency. Happens under OS X 
too but Linux is still not as capable as OS X in this sport.

...
> APPEND_TO_VERSION = -untouched
> might be Debian specific, and ignored by make. Perhaps.
> Not being sure on that .... 

I am using Linus' releases and cannot find any file containing 
APPEND_TO_VERSION in the tree.
-- 
Stefan Richter
-=====-=-=-= =-== ====-
http://arcgraph.de/sr/



