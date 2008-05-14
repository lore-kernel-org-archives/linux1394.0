Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
From: Damien Douxchamps <ddsf@douxchamps.net>
In-Reply-To: <4829DCB0.7060409@s5r6.in-berlin.de>
References: <20080513152428.GA6427@redhat.com>
	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
	<20080513171528.GA12727@redhat.com>
	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
	<4829DCB0.7060409@s5r6.in-berlin.de>
Date: Wed, 14 May 2008 22:36:18 +0900
Message-Id: <1210772179.5505.8.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Stephan, David, Jay,

On Tue, 2008-05-13 at 20:23 +0200, Stefan Richter wrote:
> David Moore wrote:
> > One option is:  If an app has allocated anything free-on-close and it  
> > dies without cleaning up, force a bus reset.  I think(?) that would  
> > stop the camera from streaming, and it would definitely clean up any  
> > dangling allocations.
> 
> The talker does generally not stop streaming by itself.  As per the spec 
> (1394-1995 clause 8.4.2.4, not altered by 1394a-2000), the "node who 
> owned the resource" is responsible to cause the talker to stop streaming 
> when a bus reset happened and the resource was not re-allocated.
> 
> How to stop the talker is not in scope of 1394 and, if I have something 
> to say in the matter :-), not in scope of the firewire-core API.
> 
> > This is the approach that Mac OS takes and it works pretty well.
> 
> That's an aspect.  Although it is not clear (to me) whether they want to 
> achieve by this hack
>    - merely that the resources are deallocated,
>    - or also as a bonus that implementations of certain unit
>      architectures stop streaming when they encountered a bus reset.
> 
> Actually, what does IIDC say?  Does the controlling application have to 
> restart the camera after each bus reset?

The application has nothing to do. IIDC cameras must resume sending data
on their own after a bus reset. From the IIDC specs:

(v1.31, §6.1, p65)
"If a bus reset occurs during camera operation, the camera continues
sourcing isochronous data immediately after the bus reset"

-- 
Damien 高原 Douxchamps    http://damien.douxchamps.net/




