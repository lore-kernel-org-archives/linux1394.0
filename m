Message-ID: <45D4885C.2070501@s5r6.in-berlin.de>
Date: Thu, 15 Feb 2007 17:20:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
References: <45BA5CFD.6070900@joow.be> <45D3A8D0.2090308@s5r6.in-berlin.de>
	<45D3ABCA.50500@s5r6.in-berlin.de>
	<200702142000.37227.dan@dennedy.org>
In-Reply-To: <200702142000.37227.dan@dennedy.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Dan Dennedy wrote:
> We can come up with scenarios for future versions of libraw1394, but the issue 
> I raise is about backwards compatibility. If there is a meaningful failure on 
> affected individual functions (EINVAL on missing ioctl), then does it make 
> sense to require a newer kernel version? And if we decide this kernel raw1394  
> change does not require a new lib version, then why change anything at all  
> in this area?

I definitely did not intend to raise the bar concerning kernel--library
compatibility. I merely didn't realize what it takes to do an API
version bump.

*If* we raised the API version to 5 for this one new ioctl, then
libraw1394 on version 3, 4, or 5 should be able to work with kernels on
any of the API versions 3, 4, or 5. Just as it is true today for 3 or 4
on one side and any of 3 or 4 on the other side.

What I missed is not only what I wrote in the grandparent post (extend
raw1394.c::state_opened to accept all of version 3, 4, 5) but also that
a version 5 libraw1394 had to retry with version 4 if 5 fails, and of
course as before with version 3 if 4 fails.

Now I see that this is quite a bit of changes---although all are
trivial---while the sole benefit of a version bump to 5 is merely a
nicer return value if a libraw1394 version 5 application client tries
the new ioctl on a version 4 or 3 kernel. In light of that, let's leave
the API version at 4.

Right? OK?

- Stefan Richter



