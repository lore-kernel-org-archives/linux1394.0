Subject: RE: Minimize the latancy of DVTS
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEONBIAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGMEONBIAB.mknecht@controlnet.com>
Message-Id: <1046372206.21708.2000.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 10:57:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Steve Kinneberg <kberg@pobox.com>, Dan Dennedy <dan@dennedy.org>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 08:08, Mark Knecht wrote:
> Steve, Dan & Dan,
>    Good morning. I was thinking about how to approach this discussion
> overnight. My thought is to make sure we agree on who all the players on the
> bus are, what their functions are, and how they are chosen. Doing this makes
> a small list. Hopefully we can agree on the list first, and then find the
> definition of what each one does. At this point I do see Steve's point on
> the IRM changing after a bus reset, so there's one mistake I made yesterday.
> Also, I do understand that this may or may not be the way the Linux
> implementation works. I'm not concerned about how we have it implemented
> right now, but just in helping make a common vision of how it is supposed to
> work that we agree upon.
> 
>    FYI - This is not a complete discussion (yet) but I'll send it along to
> get the ball rolling. The list of players that I know about, and what they
> do, is as follows:
> 
> 1) The Bus Manager. (BM) Responsible for activation of the Cycle Master,
> performance optimization, power management, speed management and topology
> management. There may or many not be a Bus Manager. (1394-1995 - Clause
> 8.1.4)

In the absence of a Bus Manager, the IRM gets the responsibility to
select and activate the Cycle Master.  I don't think the linxu1394 code
actually does that.  I think that it just depends on the root node
automatically being the cycle master.

> 
>    OK, so going this far, upon a bus reset, if there has been no topology
> change, and prior to the bus reset the root was Cycle Master, then the root
> will still be Cycle Master, the Cycle Master will immediately resume sending
> Cycle Start packets, and anyone talking can immediately begin talking again.
> (And, sort of obviously, listeners have the same information, so they can
> resume listening on the same channels.) There is NO requirement to
> reallocate channel or bandwidth to get this far. There is no reason for Iso
> traffic to stop longer than the Bus Reset time, plus the Tree Identify,
> Self-ID time, even under 1394-1995.

Clause 8.4.2.4 clearly states that owners of iso resources must
reallocate as soon as possible after a bus reset.  Furthermore, if a
resource cannot be reallocated then the associated talker must be told
to cease transmission.

(To clarify one of my previous messages, new iso resource allocations
must wait 1000 ms after a bus reset before making the new allocations.)

Some functionality that I think is missing that could help keep the bus
a little more stable across bus resets is to properly set the force_root
bit on the root node (as the spec says to do) and add the proper cycle
master selection.  If this is already done in the linux1394 stack, then
ignore my suggestion.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




