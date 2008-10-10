Message-ID: <48EFCC5B.6000204@s5r6.in-berlin.de>
Date: Fri, 10 Oct 2008 23:42:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] prevent bus reset loops with 6-port hubs
References: <20081009141012.GA9241@redhat.com>
	<48EE1EDD.3050207@s5r6.in-berlin.de>
	<20081009154018.GA11834@redhat.com>
	<tkrat.756db155aa801593@s5r6.in-berlin.de>
	<20081010202446.GA3316@redhat.com>
In-Reply-To: <20081010202446.GA3316@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> lspci -v says
> 05:0d.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306 Fire II IEEE 1394
> OHCI Link Layer Controller (rev 46) (prog-if 10 [OHCI])
>         Subsystem: VIA Technologies, Inc. VT6306 Fire II IEEE 1394 OHCI Link Layer Controller
>         Flags: bus master, medium devsel, latency 64, IRQ 225
>         Memory at ff2ff800 (32-bit, non-prefetchable) [size=2K]
>         I/O ports at cc80 [size=128]
>         Capabilities: [50] Power Management version 2

Hmm.  I did a quick test with

06:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host 
Controller (rev 46) (prog-if 10 [OHCI])
         Subsystem: VIA Technologies, Inc. IEEE 1394 Host Controller
         Flags: bus master, stepping, medium devsel, latency 64, IRQ 17
         Memory at f0000000 (32-bit, non-prefetchable) [size=2K]
         I/O ports at e000 [size=128]
         Memory at f0000800 (32-bit, non-prefetchable) [size=256]
         Capabilities: [50] Power Management version 2

(noname OHCI 1.0 CardBus card, bought less than a year ago) together 
with a Belkin 6-port hub and Unibrain Fire-i.  Doesn't exhibit the bug.

I wonder, are the MMIO resources different due to different chip 
revisions or because of different kernels?  (2.6.27-rc6 here.)

> So it's a 1394 controller, not a 1394a controller, and hence does not
> act according to the 1394a spec.

1394-1995's PHY register spec does indeed not contain the sentence about 
writes to gap_count affecting the PHY's gap_count_reset_disable.

BTW, 1394-1995-only PHYs wouldn't implement short bus reset.  Compare 
1394 clause J.4.1 and 1394a clause 5B.1.  Hence I doubt that your 6306 
is a pure 1394-1995 thing; maybe something nonstandard between 1394 and 
1394a.

>> Does your card behave better if you pass the gap count from the bus
>> manager code down to fw_core_initiate_bus_reset? Like such:
...
> Nope.  My test code actually inlined the call to update_phy_reg
> instead of changing the definition of fw_core_inititate_bus_reset(),
> but the register writes were the same as what your code would do, and
> it didn't work.  I blame it on the 6306 being a 1394 controller.

It's a pity.  It would be good to keep the bus manager code as close to 
the spec as possible on working cards.

Of course one thing that we should generally do is to fall back to gap 
count 63 if we notice that the bus refuses to uniformly adopt a lower 
gap count.

Maybe we can also specifically look out for the local PHY having gap 
count 63 while all others have a different gap count.  But this could 
perhaps also happen when our PHY joins an existing bus.  Hmm; maybe your 
6-port hub did indeed briefly sever the cable hop between itself and 
your local PHY but not between itself and the other nodes... %-|
-- 
Stefan Richter
-=====-==--- =-=- -=-=-
http://arcgraph.de/sr/



