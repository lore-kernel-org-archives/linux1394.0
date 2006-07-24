Message-ID: <44C47607.5000005@s5r6.in-berlin.de>
Date: Mon, 24 Jul 2006 09:25:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
References: <FF83FC15-2353-4161-AA6D-4D6C73089902@dasice.com>
	<44C3F3EB.3030203@s5r6.in-berlin.de>
	<356E5194-FDDF-4CB5-A261-73D6249C4BDB@dasice.com>
In-Reply-To: <356E5194-FDDF-4CB5-A261-73D6249C4BDB@dasice.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dave <linux1394-devel@dasice.com>
Cc: linux1394-devel@lists.sourceforge.net

Dave wrote:
[multi-channel IT/IR]
> I thought of this idea, and I found that it did not work.  When I try

It's the only way to achieve a bandwidth of 64 MB/s on a single bus if
you use IT/IR. It might be simpler to use AT/AR because then you don't
have channels but you would of course lose the guaranteed fixed speed.
But perhaps this won't matter much if you don't run any other traffic on
the FireWire bus (and if the serving application is able to maintain a
maximum latency).

> to run my example sending code (based on sendiso.c), it works fine when
> I have only one channel transmitting 4096 bytes at S800 (speedcode 3).
> 
> However, when I start a second process transmitting on a different  
> channel simultaneously, one of the processes randomly hangs.  I
> determined that the hang point was inside raw1394_loop_iterate(), at
> the point where the library does an fread('/dev/raw1394').
> 
> This indicates to me that there is most likely a problem with the  
> hardware, and your thoughts seem to confirm this fact.

I rather think that's a software problem, i.e. driver problem. These
link layer controllers are built to receive and transmit on more than
one iso channel. In case you didn't check out the OHCI specification
already (see "links" at www.linux1394.org), there are possibilities to
join more than one channel in one IR DMA context, or to use more than
one IR or IT DMA context for one channel each. Linux 2.6.16 and later
print the number of implemented iso contexts when ohci1394 is loaded but
it is also mentioned in TI's manual. Search the web for "TSB82AA2 1394b
OHCI-Lynx Controller Data Manual". It appears there are 8 IT and 4 IR
DMA contexts. (I could check what ohci1394 prints for my TSB82AA2 card
later today.)

Point Grey Research say they tested up to 5 channels:
http://www.ptgrey.com/support/kb/index.asp?a=4&q=146

I don't know though if and how multi-channel IR mode or multi-contexts/
single-channel IR or IT mode can be programmed via libraw1394. I never
programmed or even used libraw1394 for IT or IR yet. I know though that
some people have applications that receive from multiple channels.

BTW, some people reported that IT has been broken since Linux 2.6.13.
Linux 2.6.12 was the last kernel that worked for them. Nobody hunted
this bug down yet.

> The card is a PCI-X card, so it is in 64-bit mode.
> Here is a link to the specifications:
> 
> http://www.indigita.com/products/pdf/QuikFire%20804%20Data%20Sheet.pdf
> 
> Come to think of it, I am wondering exactly what Indigita had to do  
> to fit 4 TI interface chips onto one PCI-X bus interface.  The card
> has 4 separate PHY chips and 4 separate TI TSB82AA2 Link Layer chips.

Woa, that's wide. They obviously have a glue chip which splits the
card's 64bit@133MHzj interface between the LLCs' 64bit@33MHz interfaces.

> My guess is that they optimized this card for single channel (soft- 
> RAID-type) applications.

The term "channel" as used in their data sheet refers to hardware
channels like on parallel SCSI or ATA adapters. I.e. they use the term
equivalently to "link layer controller", not as in "isochronous FireWire
protocol channels".

I think it's unlikely that their TSB82AA2s behave differently from those
found on single-LLC cards.

> Has anyone had any luck or experience with transmitting multiple 4096  
> byte-length iso channels with 1394b cards?

-- 
Stefan Richter
-=====-=-==- -=== ==---
http://arcgraph.de/sr/



