Message-ID: <487A50C9.8060907@s5r6.in-berlin.de>
Date: Sun, 13 Jul 2008 21:00:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	
	<4879E537.5070807@s5r6.in-berlin.de>
	<1215966984.17963.55.camel@pisces.mit.edu>
In-Reply-To: <1215966984.17963.55.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sun, 2008-07-13 at 13:21 +0200, Stefan Richter wrote:
>> So the format of the secondary buffer with N >= 8 would be
>> 	rrrr tttt	- reserved, timeStamp =
>> 	         	  3 bits cycleSeconds, 13 bits cycleCount
>> 	hhhh hhhh	- IEEE 1394 isochronous packet header
>> 	cccc cccc	- if N > 8, CIP header or whatever
>>
> 
> I was thinking "hhhh hhhh" first followed by "rrrr tttt".  That way, the
> header_size=4 case is identical pre-patch and post-patch.

Well, header_size = 4 should of course stay "hhhh hhhh".  (If we go the 
route of changing the semantics of header_size in 
FW_CDEV_IOC_CREATE_ISO_CONTEXT, that is.  But if we go with a new ioctl, 
then the 4 byte version of that ioctl could probably be "rrrr tttt" to 
keep things simple, even if nobody would ever use that constellation.)

The benefit of doing "rrrr tttt , hhhh hhhh (, cccc cccc)*" in case of 
header_size = 8 or more would be that this is the format as per OHCI 1.1 
section 10.6.2.1.  If you do it the other way around, the kernel would 
have to swap the first two quadlets for each header.

[ a) redefine header_size of FW_CDEV_IOC_CREATE_ISO_CONTEXT,
   b) add a new ioctl,
   c) ... ]
> We could also just provide a simple ioctl
> that when called, "turns on" the new semantics of header_size, and by
> default it would stay the old semantics.
> 
> I'm willing to implement it using any of the above methods, whichever
> you think is best.

I don't like this 3rd option.  The less dependent an ioctl is on 
previous context, the better.

According to your explanation of libraw1394's iso API usage, it doesn't 
really matter to libraw1394's inner workings whether it will be a) or 
b).  In case of a), a bump of FW_CDEV_VERSION is o course a must.  In 
case of b), we should also increment FW_CDEV_VERSION because

	if (handle->kernel_abi_version < 2)
		do_it_the_old_way;
	else
		do_it_the_better_way;

looks much simpler than trying the new _CREATE_ ioctl and falling back 
to trying the old _CREATE_ ioctl in case of EINVAL error status (which 
could have other reasons) and then store the mode in the handle.

(Right now there is no fw.h::fw_handle_t.kernel_abi_version but it would 
be trivial to add.)

Besides, all code using a new ioctl or struct needs to be cluttered with

#ifdef FW_FANCY_NEW_IOCTL
	/* code which uses the feature */
#else
	/* if necessary, fallback code for compilation with old
	 * kernel headers */
#endif

So I'm beginning to think your first suggestion to change the semantics 
of the existing header_size argument is the simplest option overall. 
There would be the danger that somebody develops a Juju client which 
sets header_size = 8 or more and expects "hhhh hhhh (, cccc cccc)+", but 
I would hope that somebody who develops such a direct kernel ABI 
accessor looks either at recent kernel headers or looks at how 
libraw1394 or libdc1394 use the kernel ABI.

But let's see what others think about it.

BTW, another option for libraw1394 or/and libdc1394 would be

#ifndef FW_FANCY_NEW_IOCTL
#error Sorry, we don't support that kernel headers version.
#endif

and
	if (handle->kernel_abi_version < 2) {
		fprintf(stderr, "Your kernel is too old.\n");
		errno = ENOSYS;
		return -1;
	}

if a kernel feature is important enough to not bother with kernels which 
don't have that feature.  I don't know if the OHCI time stamp falls into 
this category.  But on the other hand, Juju in Linux 2.6.24 and older is 
dangerously buggy (or even 2.6.26 which still reliably panics after many 
bus resets), therefore running moderately old Juju code is not a good 
idea anyway.
-- 
Stefan Richter
-=====-==--- -=== -==-=
http://arcgraph.de/sr/



