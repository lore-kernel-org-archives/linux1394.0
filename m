From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201102261002.p1QA2PCD007443@mercury.physics.adelaide.edu.au>
Subject: Re: [FFADO-devel] [PATCH libraw1394] fix start_on_cycle on
	firewire-core
Date: Sat, 26 Feb 2011 20:32:25 +1030 (CST)
In-Reply-To: <4D676090.80300@ladisch.de> from "Clemens Ladisch" at Feb 25,
	2011 08:56:00 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Clemens wrote:
> The old stack (and now libraw1394 with the new stack) takes the seconds
> bits from the current cycle timer, so there is a race when the cycler
> counter is wrapping around, i.e., the programmed start time is either
> zero to one or one to two seconds in the future.

Yep, that makes sense given what I've been seeing.

> > Could the issue you've addressed be the cause for some of the FFADO startup
> > glitches under the new stack that we've been seeing lately?
> 
> If FFADO doesn't expect the actual packet times to be off by a few
> seconds, this is possible.  I'd expect the DICE fix to haver a bigger
> effect, though.

This be the batching fix?  I've just read the tail-end of that discussion
and I tend to agree.  I'll do some more reading and run some more tests here
at some point soon, but certainly if there was unintended delays through
libraw1394 it *may* explain some of the very strange issues I've seen from
time to time with MOTU and (more recently) RME devices.

> I'd think that ultimately, FFADO shouldn't try to use the new stack
> through the libraw1394 API.

True, I think most of us probably think that.  However, at present that's
what it does so I guess we've got to make the best of it for the moment.

Regards
  jonathan



