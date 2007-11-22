Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <1195591135.23387.26.camel@aries.csail.mit.edu>
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
	<1195591135.23387.26.camel@aries.csail.mit.edu>
Date: Thu, 22 Nov 2007 11:41:18 +0900
Message-Id: <1195699278.6452.20.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hello David, all,

On Tue, 2007-11-20 at 15:38 -0500, David Moore wrote:
> I'm not sure what the bottleneck is, but if it was the kmalloc, it could
> be alleviated by using a buffer pool rather than using kmalloc for every
> buffer.  The memcpy might not be a serious performance issue.
> 
> Either way, I suppose the true question is:  Is it possible to achieve a
> zero-copy iso implementation on juju with the current userspace API?
> 
> If the answer is no, I presume the choices are: 1) change the API or 2)
> accept slightly lower performance with OHCI 1.0 under Juju than with the
> old stack.

Having a DMA capture that's not zero-copy is a serious drawback. Larger
PCs may not be in big trouble, but embedded systems (e.g. robots) using
firewire cameras will probably not like this. If the 30% CPU usage that
Jarod observed refers to capture only (no conversion, IOW not coriander)
then juju is not suitable for IIDC cameras, at least not yet ;)

I'm not familiar at all with the kernel-space code of 1394 so I can't
help much there. But I can do some benchmarking with a number of
different cameras, hubs, etc... if it may help.

-- 
Damien 高原 Douxchamps
Assistant Professor, Image Processing Laboratory, NAIST
http://damien.douxchamps.net/





