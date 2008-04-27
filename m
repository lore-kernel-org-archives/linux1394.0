Message-ID: <48149E34.8000608@s5r6.in-berlin.de>
Date: Sun, 27 Apr 2008 17:39:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2 update] firewire: insist on successive self ID complete
	events
References: <tkrat.b99824b37365e037@s5r6.in-berlin.de>
	<tkrat.00038248cbf40b77@s5r6.in-berlin.de>
	<tkrat.f63ec71babd13755@s5r6.in-berlin.de>
	<4808D03C.3080403@s5r6.in-berlin.de>
In-Reply-To: <4808D03C.3080403@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2008-04-18:
[selfID events with non-consecutive generations]
> happen quite regularly when camcorders are plugged in or out 
> or switched on or off, or when bus-powered hubs are plugged in, 
> and similar situations --- depending on the PHYs on the bus.
> 
> The conclusion that we have to discard the old topology data in this 
> situation still stands.
> 
> However, although we have to discard node data, we should not discard 
> _device_ data.  Chances are that some devices remained on the bus.  At 
> least the local node's device will obviously still be there.
...
The ieee1394 stack is not affected by this.

Two other problems:

   - A self-powered disk enclosure which is able to work as repeater when
     only bus-powered switches its repeater off for a brief moment when
     going from self power to bus power.

     The ieee1394 stack is not affected by this either.  It happens fast
     enough that ieee1394's nodemgr doesn't notice that nodes behind that
     enclosure/repeater went briefly away.  Hence connections between
     sbp2 and these other nodes stay alive.  Not so with firewire-core
     and firewire-sbp2.

   - There appears to be a bug in certain 1394b PHY chips which result in
     connection loss to all attached nodes during heavy IO.  Sometimes
     the PHY recovers immediately, sometimes it only recovers by being
     reset.  http://bugzilla.kernel.org/show_bug.cgi?id=10307

     The ieee1394 stack and the firewire stack are both affected by this.

Apart from the occasional need to reset the PHY in the last case, all 
three problems can be solved in a single way:  Destroy device 
representations only after some time has passed since the last bus reset 
and if no node with identical config ROM has been discovered in the 
meantime.

Two questions remain:

Do we implement connection loss recovery for firewire-sbp2's device 
representations or for firewire-core's device representations?  I think 
the latter is appropriate, because device file removal and readdition is 
as disruptive to userspace drivers as removal and readdition is for 
firewire-sbp2.

Do we address the third problem also in the ieee1394 stack, and how?  We 
can do so if someone spends the time; e.g. in a way as mentioned in bug 
10307 comment #6.
-- 
Stefan Richter
-=====-==--- -=-- ==-==
http://arcgraph.de/sr/



