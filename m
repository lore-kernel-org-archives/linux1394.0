Message-ID: <475841BB.3040201@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 19:38:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bandwidth (de-)allocation in driver ?
References: <20071206112820.GA15057@ingate.macqel>
	<1196960109.28500.18.camel@pisces.mit.edu>
In-Reply-To: <1196960109.28500.18.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

David Moore wrote:
> On Thu, 2007-12-06 at 12:28 +0100, Philippe De Muyter wrote:
>> I would like to know if the Juju driver is aware of the bandwidth allocation
>> for e.g. dc1394 cameras, so that for processes that for any reason would not
>> release the bandwidth they allocated, the driver could do that himself,
>> juste like Linux does for everything else : memory, sockets, file
>> descriptors etc. are freed when a process dies.

There is a small difference:  There is nowhere a rule that the same
process which allocated an isochronous resource is also the one which
will/ has to de-allocate it.  But it is of course by far the most common
case and could therefore be supported by a dedicated API.

>> If not, would that be doable or is there any reason preventing that ?
>>
> 
> At present, the Juju driver does no bandwidth allocation at all.

Just to avoid misunderstandings:  It certainly cannot and must not
allocate bandwidth on its own.  It should merely provide an abstraction
of the allocation procedure, so that it is able to automate the
de-allocation procedure.

> Nobody has gotten around to adding that feature yet.
> 
> However, when it gets added, the plan is to do it exactly the way you
> describe, so that it can be freed automatically if there is a failure.
> I'm not sure who's todo list the feature is on, but I may end up doing
> it at some point if I have some free time.

I'm sure it hasn't been on anyone's todo list.  I added it to
http://wiki.linux1394.org/ToDo now, also with pointers to this
mailinglist thread and to your respective posting a year ago.  Not that
I believe that page to speed up anything; it's merely there so that
things don't get out of sight.

BTW, if iso resource de-allocation is automated (IOW iso resource usage
is optionally tracked by the kernel), what implications are there for
iso resource re-allocation?  If re-allocation is left to the process to
do, what if re-allocation fails?  De-allocation must be prevented then.
Vice versa, if re-allocation is automatically done by the kernel, what
if re-allocation fails?  Does the userspace process need to be notified?
-- 
Stefan Richter
-=====-=-=== ==-- --==-
http://arcgraph.de/sr/



