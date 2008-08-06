Message-ID: <20080806141445.13940.qmail@stuge.se>
Date: Wed, 6 Aug 2008 16:14:45 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: Agere FW323 ?
References: <20080806084544.20502.qmail@stuge.se>
	<48998493.1030408@s5r6.in-berlin.de>
	<48998C55.7010405@s5r6.in-berlin.de>
	<20080806084544.20502.qmail@stuge.se>
	<48998493.1030408@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <48998C55.7010405@s5r6.in-berlin.de>
	<48998493.1030408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for your reply!

On Wed, Aug 06, 2008 at 01:01:39PM +0200, Stefan Richter wrote:
> > Any experiences with this OHCI controller, good or bad?
> 
> From all what I heard, FW323 is a good chip.  It is also quite
> common because e.g. many Apple notebooks and desktops have one.

Aha! Great info. Thanks so much!


> Potential caveats:
> 
> 1.) FW323 can be configured by the card vendor as OHCI 1.1 or OHCI 1.0
> compliant chip.  The latter basically means that dual-buffer IR DMA is
> disabled, and only packet-per-buffer and buffer-fill remain as options
> for IR DMA.  _Why_ anybody would disable this feature is beyond me.
> Apple does.  I assume it is an oversight of the board makers.

I see. I'll find this out I guess, I'm going to order a board for
testing. Is 1.0 == 1394 and 1.1 == 1394a ? It's marketed as 1394a so
hopefully.. :)


> The new firewire drivers benefit from dual-buffer if it is available.
> The old drivers don't use dual-buffer.

My idea is still DV, so the possibly reduced latency with double
buffering is great!


> 2.) The board which you are looking at requires jumper cables from board
> to connectors.  IME with similar solutions for front panels of desktop
> PCs, this may introduce noise on the bus.
> 
> PS:  OTOH you get the board and the cable assembly from a single vendor,
> unlike PC motherboards and cases with such jumper cables.

Thing is that I must have mini-PCI for this to fit my intended
enclosure, so unless I make a custom PCB I don't have much choice. :\


> The question remains how much thought was put into the design of
> the board + cable assembly and to what extent it was tested for
> compliance.

What testing procedures are there that I could press the vendor for?

I expect Global American to only be a reseller type company. They
probably don't even know who the ODM is.


Thanks so much for your input!

//Peter



