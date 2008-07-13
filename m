Subject: Re: Iso header timestamp
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4879E537.5070807@s5r6.in-berlin.de>
References: <1215920480.17963.35.camel@pisces.mit.edu>
	<4879E537.5070807@s5r6.in-berlin.de>
Date: Sun, 13 Jul 2008 09:36:24 -0700
Message-Id: <1215966984.17963.55.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2008-07-13 at 13:21 +0200, Stefan Richter wrote:
> What are the consequences for libraw1394 and its users?  Right now 
> libraw1394 always sets header_size = 4, i.e. lets the kernel save the 
> IEEE 1394 isochronous packet header into the secondary buffer --- but 
> then doesn't look at it --- or does it?  Also, the cycle argument which 
> libraw1394 feeds into the iso receive handler is obtained once per 
> interrupt from fw_cdev_event_iso_interrupt.cycle and then simply 
> incremented for each following packet without interrupt flag (but this 
> method isn't accurate), right?
> 

Right.  libraw1394 uses header_size=4 and parses the header quadlet to
provide len/tag/channel/sy to the callback.  And as you said it gets
"cycle" from the interrupt struct and increments it manually.  I hope
nobody is currently using that value for timing because it will produce
really inaccurate results.

So the implication for libraw1394 is that we can do header_size=8 once
this feature is in place, and then provide a very accurate cycle time in
the callback.

(libdc1394 will use it in much the same way)

> 
> So the format of the secondary buffer with N >= 8 would be
> 	rrrr tttt	- reserved, timeStamp =
> 	         	  3 bits cycleSeconds, 13 bits cycleCount
> 	hhhh hhhh	- IEEE 1394 isochronous packet header
> 	cccc cccc	- if N > 8, CIP header or whatever
> 

I was thinking "hhhh hhhh" first followed by "rrrr tttt".  That way, the
header_size=4 case is identical pre-patch and post-patch.

> Basically yes.  If you do it this way, an application client has to 
> first probe the kernel ABI version with FW_CDEV_IOC_GET_INFO.  If the 
> returned fw_cdev_get_info.version is too old, then the client has to use 
> the old semantics of fw_cdev_create_iso_context.header_size or has to 
> tell the user to upgrade the kernel...
> 

Right, that's what I was thinking as well.

> What about the (only hypothetical?) case that somebody writes a client 
> for the old header_size semantics and runs it on a newer kernel?
> 

Yes, bad things would happen in this case, unless they provided
version=1 in their GET_INFO ioctl so the kernel knows to fall back -- as
you said, something we can't rely on.

> Another approach for the timeStamp feature would be to add an ioctl 
> number.  This would provide the same functionality as 
> FW_CDEV_IOC_CREATE_ISO_CONTEXT except that also the timeStamp is saved 
> in the secondary buffer.

Yes, that's another option.  We could also just provide a simple ioctl
that when called, "turns on" the new semantics of header_size, and by
default it would stay the old semantics.

I'm willing to implement it using any of the above methods, whichever
you think is best.

-David




