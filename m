From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201102250039.p1P0d1ej017789@turbo.physics.adelaide.edu.au>
Subject: Re: [FFADO-devel] [PATCH libraw1394] fix start_on_cycle on
	firewire-core
Date: Fri, 25 Feb 2011 11:09:01 +1030 (CST)
In-Reply-To: <mailman.47747.1298565180.16049.ffado-devel@lists.sourceforge.net>
	from "ffado-devel-request@lists.sourceforge.net" at Feb 24,
	2011 04:33:00 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ffado-devel@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Clemens

> Libraw1394 uses raw1394's convention of cycle numbers always being less
> than one second, i.e., in the range 0..7999.

Yeah, and that very issue has bitten me in the past at least under the old
stack.  From what I recall the old stack's kernel driver actually carries 2
bits for a seconds field and includes these in the comparison when working
out if it's time to start or not.  If this wasn't taken into account one
could see a delay of up to 4 seconds before the iso streaming was started
(at least on the transmit side).

In my case the solution at the time was to instruct the kernel to start
things immediately (by passing -1 as the start cycle).

I'm not actually certain that the old stack's behaviour was correct here,
but since I had a workaround for my problem (and because the old stack is
deprecated anyway) I didn't bother to analyse the issue any further.

Could the issue you've addressed be the cause for some of the FFADO startup
glitches under the new stack that we've been seeing lately (I don't know
enough about non-MOTU non-RME drivers to determine if it is significant or
not)?

Regards
  jonathan



