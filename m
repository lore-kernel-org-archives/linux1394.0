Subject: Re: PATCH: gasp-666
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20021118184157.GB12408@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek>
	<20021116050814.GD522@phunnypharm.org> <3DD61A2C.90305@ict.tuwien.ac.at>
	<20021116154552.GG522@phunnypharm.org>
	<20021116162136.GI522@phunnypharm.org> <1037640437.5306.14.camel@stevek> 
	<20021118184157.GB12408@phunnypharm.org>
Message-Id: <1037648100.5306.53.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 11:36:06 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-11-18 at 10:41, Ben Collins wrote:
> On Mon, Nov 18, 2002 at 09:27:17AM -0800, Steve Kinneberg wrote:
> > According to IEEE 1394a-2000, section 8.3.2.3.8, there is a table that
> > sets the initial value of channels_available_hi to 0xfffffffe.  So I
> > believe that setting the value to 0xfffffffe is correct.  One thing to
> > keep in mind is that bit 0 in the spec. is not bit 0 in C and bit 31 is
> > the one to be cleared.  However, I will concede that I need to look over
> > the handling of endianness for my changes in the lock_regs() and
> > lock64_regs().
> 
> Damnit. I just read the sections and it seems that their bit 0 == my bit
> 31. I looked at some example source code (don't ask) and it's true. Bit
> 0 == channel 31 and bit 31 == channel 0.
> 
> They do things like
> 
> 	shift = channelNo % 31;
> 
> 	cmp = 0x80000000 >> shift;

I think this snippet is for users of the lock requests on the
channels_available registers rather than implementors of the lock
request.  The compare_and_swap lock operation essentially dictates that
the lock requester set and/or clear the desired bits/values.  The
implementor of the register then checks if the request is valid before
carrying out the requested change.  Thats why the requester needs to
send the old value and new value.

It maybe worth considering some convenience functions/macros, at least
for the user space side, to do bit ops as a way of mitigating future
confusion.  (Nothing like having to deal with little endian, big endian,
and having "bit 0" refer to different bits depending on what your
looking at.)

> 
> Then they use cmp for what to set in addrHi or addrLo. You may want to
> consider this for your rework. Store this value local and keep the
> cpu_to_be32() and be32_to_cpu() that gets used when the value is
> set/read from the bus.

I'm checking the usage of cpu_to_be32() and be32_to_cpu() on the
parameters to lock_regs() and lock64_regs() for the channels_available
and bandwidth_available registers as that is where they need to be (I
think).

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




