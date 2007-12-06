Subject: Re: bandwidth (de-)allocation in driver ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20071206112820.GA15057@ingate.macqel>
References: <20071206112820.GA15057@ingate.macqel>
Date: Thu, 06 Dec 2007 11:55:09 -0500
Message-Id: <1196960109.28500.18.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2007-12-06 at 12:28 +0100, Philippe De Muyter wrote:
> Hi all,
> 
> I loosely follow the list, and I am really interested by the new "Juju" driver.
> 
> I would like to know if the Juju driver is aware of the bandwidth allocation
> for e.g. dc1394 cameras, so that for processes that for any reason would not
> release the bandwidth they allocated, the driver could do that himself,
> juste like Linux does for everything else : memory, sockets, file
> descriptors etc. are freed when a process dies.
> 
> If not, would that be doable or is there any reason preventing that ?
> 

At present, the Juju driver does no bandwidth allocation at all.  Nobody
has gotten around to adding that feature yet.

However, when it gets added, the plan is to do it exactly the way you
describe, so that it can be freed automatically if there is a failure.
I'm not sure who's todo list the feature is on, but I may end up doing
it at some point if I have some free time.

-David




