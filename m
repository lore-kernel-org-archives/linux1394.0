Message-ID: <4D676090.80300@ladisch.de>
Date: Fri, 25 Feb 2011 08:56:00 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] [PATCH libraw1394] fix start_on_cycle on
	firewire-core
References: <201102250039.p1P0d1ej017789@turbo.physics.adelaide.edu.au>
In-Reply-To: <201102250039.p1P0d1ej017789@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> > Libraw1394 uses raw1394's convention of cycle numbers always being less
> > than one second, i.e., in the range 0..7999.
> 
> Yeah, and that very issue has bitten me in the past at least under the old
> stack.  From what I recall the old stack's kernel driver actually carries 2
> bits for a seconds field and includes these in the comparison when working
> out if it's time to start or not.  [...]
> I'm not actually certain that the old stack's behaviour was correct here,

The old stack (and now libraw1394 with the new stack) takes the seconds
bits from the current cycle timer, so there is a race when the cycler
counter is wrapping around, i.e., the programmed start time is either
zero to one or one to two seconds in the future.

> Could the issue you've addressed be the cause for some of the FFADO startup
> glitches under the new stack that we've been seeing lately?

If FFADO doesn't expect the actual packet times to be off by a few
seconds, this is possible.  I'd expect the DICE fix to haver a bigger
effect, though.

I'd think that ultimately, FFADO shouldn't try to use the new stack
through the libraw1394 API.


Regards,
Clemens



