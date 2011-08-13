Date: Sat, 13 Aug 2011 14:09:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the 
	Config ROM
Message-ID: <20110813140914.61c5b847@stein>
In-Reply-To: <courier.000000004E4656E1.00007EEC@p600.netmaster.dk>
References: <1397386.z0JjEZQvmx@nano> <20110731125156.13208bf5@stein>
	<2551171.bEa9yiqdyn@nano> <20110803133711.00419e7b@stein>
	<20110804212034.223d3a07@stein> <20110804214632.66293d43@stein>
	<20110804232458.1fccc379@stein> <20110807152018.44efbff0@stein>
	<courier.000000004E4656E1.00007EEC@p600.netmaster.dk>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tps <tps@netmaster.dk>
Cc: linux1394-devel@lists.sourceforge.net, =?UTF-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>

On Aug 13 tps wrote:
> I tested your patch with my Panasonic AG-EZ30. 
> 
> Now I see that the /dev/fw1 is created. 

Thank you for taking the time and confirming that at least /this/ part
works now.

> I get a seqfault when I call dvgrab -noavc -card 0. 
> 
> Below is dmesg from I turn on the Panasonic AG-EZ30 until I get the 
> seqfault from dvgrab. No file is created by dvgrab. 
> 
> [   86.694772] firewire_ohci 0000:16:00.0: enabling device (0000 -> 0002)
> [   86.694792] firewire_ohci 0000:16:00.0: PCI INT A -> GSI 16 (level, low) -> IRQ 16
> [   86.694807] firewire_ohci 0000:16:00.0: setting latency timer to 64
> [   86.748193] firewire_ohci: Added fw-ohci device 0000:16:00.0, OHCI v1.10, 4 IR + 4 IT contexts, quirks 0x1
> [   87.248349] firewire_core: created device fw0: GUID 0000000000000000, S400
> [  176.814203] firewire_core: skipped bus generations, destroying all nodes
> [  177.312190] firewire_core: rediscovered device fw0
> [  177.312234] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  177.312547] firewire_core: skipped bus generations, destroying all nodes
> [  177.412061] firewire_core: giving up on config rom for node id ffc0
> [  177.812192] firewire_core: rediscovered device fw0
> [  178.696119] firewire_core: created device fw1: GUID 0080458010575073, S100
> [  240.049088] show_signal_msg: 15 callbacks suppressed
> [  240.049099] dvgrab[1708]: segfault at 934d1a62 ip 0806c8b2 sp b04da070 error 4 in dvgrab[8048000+3e000] 

Hm, not sure what happened.

One thing that sticks out --- bit is possibly unrelated --- is the invalid
GUID 0000000000000000 of your controller card.  This in itself is rather
harmless, but it shows that the card or board manufacturer put bogus data
into the controller's PROM.  Well, if dvgrab is able to work with another
camcorder through this card, it very likely is unrelated to the segfault.

I wonder what hides behind the "show_signal_msg: 15 callbacks suppressed".

Maybe we learn something if you run
# echo 3 > /sys/module/firewire_ohci/parameters/debug
before you start dvgrab.

> Perhaps the Panasonic AG-EZ30 is ready for retirement! 

That's exactly what the first Google hit in a search for "Panasonic
AG-EZ30" says:  ;-/
http://www.retrevo.com/s/Panasonic-AG-EZ30-Camcorders-review-manual/id/337bh750/t/1-2/

But that would be a pity, considering that this is a 3CCD camcorder, not
the usual single-tiny-CCD noise-with-a-few-pixels-of-actual-video-mixed-in
generator.  I just had a look at code of gscanbus, dvgrab, and the
libraries that dvgrab and kino are using; I will be posting about this
shortly.
-- 
Stefan Richter
-=====-==-== =--- -==-=
http://arcgraph.de/sr/



