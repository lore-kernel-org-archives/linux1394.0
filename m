Subject: Re: Iso header timestamp
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <487A50C9.8060907@s5r6.in-berlin.de>
References: <1215920480.17963.35.camel@pisces.mit.edu>
	<4879E537.5070807@s5r6.in-berlin.de>
	<1215966984.17963.55.camel@pisces.mit.edu>
	<487A50C9.8060907@s5r6.in-berlin.de>
Date: Sun, 13 Jul 2008 14:32:53 -0700
Message-Id: <1215984773.7646.3.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2008-07-13 at 21:00 +0200, Stefan Richter wrote:

> The benefit of doing "rrrr tttt , hhhh hhhh (, cccc cccc)*" in case of 
> header_size = 8 or more would be that this is the format as per OHCI 1.1 
> section 10.6.2.1.  If you do it the other way around, the kernel would 
> have to swap the first two quadlets for each header.
> 

The kernel already has to do a manual fixup of endianness for these
quadlets, so there is no extra work to do the ordering this way.


> BTW, another option for libraw1394 or/and libdc1394 would be
> 
> #ifndef FW_FANCY_NEW_IOCTL
> #error Sorry, we don't support that kernel headers version.
> #endif
> 
> and
> 	if (handle->kernel_abi_version < 2) {
> 		fprintf(stderr, "Your kernel is too old.\n");
> 		errno = ENOSYS;
> 		return -1;
> 	}
> 
> if a kernel feature is important enough to not bother with kernels which 
> don't have that feature.  I don't know if the OHCI time stamp falls into 
> this category.  But on the other hand, Juju in Linux 2.6.24 and older is 
> dangerously buggy (or even 2.6.26 which still reliably panics after many 
> bus resets), therefore running moderately old Juju code is not a good 
> idea anyway.

We can support the fallback in libraw1394 and libdc1394 for a while and
maybe remove it after a year or so, deprecating support for kernels
older than 2.6.26 if you want.

-David




