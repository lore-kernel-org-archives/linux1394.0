Subject: Re: finding the busmgr
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1080350600.3242.33.camel@marksmusic.myvnc.com>
References: <200403261927.i2QJRWRo030617@einhorn.in-berlin.de>
	 <1080336274.27032.61.camel@stevek.sncorp.intranet.com>
	 <1080350600.3242.33.camel@marksmusic.myvnc.com>
Message-Id: <1080354722.6825.7.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 26 18:43:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-03-26 at 17:23, Mark Knecht wrote:
> On Fri, 2004-03-26 at 13:24, Steve Kinneberg wrote:

[... inserted quote from Stefan's post for context clarification...]

On Fri, 2004-03-26 at 11:30, Stefan Richter wrote:
> It is not an ultimate fix for the functional problem. Even if one
> or more nodes with set BMC flag are connected, there may still be
> no bus manager... ;-)

> 
> > If a node is not going to take the role of bus manager, then it has no
> > business setting its BMC flag. 
> 
> Hum...I think it has to set its BMC flag. The node doesn't know if a
> more capable BMC capable device is on the net. It sets its bit, then
> finds out that it's not the most capable (I.e. - the 1394.1 bridge on
> the bus has more capabilities) so it defers. It still has to set its BMC
> bit and leave it set since after a bus reset the .1 bridge may be gone
> and it will become the bus manager...

What I meant (taken in context of replying to Stefan's message) is that
a node that sets its BMC flag had better take on the role of bus manager
if no other node is already the bus manager.  In other words, a node
that has no intention of performing bus manager duties should have its
BMC bit cleared (as the Linux 1394 stack does).

> 
> - Mark
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=1470&alloc_id=3638&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg




