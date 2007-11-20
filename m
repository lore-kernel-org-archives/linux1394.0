Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4743400D.2060508@s5r6.in-berlin.de>
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
Date: Tue, 20 Nov 2007 15:38:55 -0500
Message-Id: <1195591135.23387.26.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2007-11-20 at 21:14 +0100, Stefan Richter wrote:
> > but its still a lot better than nothing, eh?
> 
> Needless to say, as long as the new stack drops packets on systems where
> the old stack doesn't, or even if there will merely remain a
> considerably higher CPU load than with the old stack, it is not a
> feasible replacement for the old stack.  Also, if it takes us too long
> to resolve this, we will eventually be asked what's up with having two
> IEEE 1394 stacks in the kernel for so long, one stagnating and the other
> partially unusable, and both clearly undermaintained.

I haven't tried the patch yet, but upon inspection, it looks like the
reason that it might perform worse than the old stack is that it uses a
kmalloc() and memcpy() for every ISO packet received (only with OHCI
1.0), whereas the old stack didn't need this.

I presume (but I'm not certain) the reason for the extra kmalloc and
memcpy is so that the userspace API can be kept identical to the
dual-buffer API already in use for Juju.  Although the extra memcpy is
not necessary when using dual-buffer in OHCI 1.1, the extra memcpy is
necessary to emulate that capability on OHCI 1.0.  This would probably
be true even if buffer-fill was used instead of packet-per-buffer.  Is
that right?

I'm not sure what the bottleneck is, but if it was the kmalloc, it could
be alleviated by using a buffer pool rather than using kmalloc for every
buffer.  The memcpy might not be a serious performance issue.

Either way, I suppose the true question is:  Is it possible to achieve a
zero-copy iso implementation on juju with the current userspace API?

If the answer is no, I presume the choices are: 1) change the API or 2)
accept slightly lower performance with OHCI 1.0 under Juju than with the
old stack.

Is that a fair assessment?

By the way, I'm willing to do some testing with IIDC cameras since I
have a few.  I'll have to track down some OHCI 1.0 hardware first
though...

-David




