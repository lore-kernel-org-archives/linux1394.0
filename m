Message-ID: <4CEE3897.9060508@ladisch.de>
Date: Thu, 25 Nov 2010 11:21:11 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v2] firewire: ohci: AR rewrite
References: <4CE4E5AD.6060100@ladisch.de>	
	<1290396143.24787.1.camel@maxim-laptop>	<4CEA73BF.6060400@ladisch.de>	
	<1290485181.6743.12.camel@MAIN> <4CEB96D1.6010102@ladisch.de>	
	<4CECBDCA.4000208@ladisch.de>
	<1290676656.4130.14.camel@maxim-laptop>
In-Reply-To: <1290676656.4130.14.camel@maxim-laptop>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> This patch is *much* better, no crashes during stress test now.
> 
> However there are still few issues:
> 
> * According to OHCI spec 8.4.2, it explicitly prohibits the 3 buffer
> split for AR request receive.
> Maybe use 8K buffers after all?

For AR responses, the controller must support 3-buffer splits, and I'm
assuming that both AR contexts are implemented identically.

Anyway, using 4K buffers is not worse than the old code, and there are
known (well, suspected) bugs with some controllers when using buffers
larger than 4K.  I don't want to introduce regressions by doing things
too much differently.

> * Code hits the same BUG_ON on resume from ram on my TI.
> It happens because as I already explained, on context start it ignores
> the res_count and uses req_count instead.

Yes, on resume, all descriptors must be reset.  I'll fix this.
(But didn't the old code have a similar bug?)

> * The 16K buffer isn't enough.

I've just used the minimum that works correctly on my machine (where
"correctly" means "doesn't drop packets").

> I get the RCODE_BUSY error on the sending node as soon as the receiving
> node is put under some load, in addition to 100% load that netcat
> produces.
> 
> Even scrolling in terminal is enough.

When your controller returns ack_busy, it works correctly.  ;-)

> Bumping the buffer size to 64K (as was in my patch) fixes this issue.

On my machine, using more than 24K doesn't improve things, but this is
with an idle quadcore and always with a VIA controller involved.

It might be useful to make the buffer size configurable at runtime, but
that would belong into a separate patch.


Regards,
Clemens



