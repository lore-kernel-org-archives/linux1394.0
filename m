Subject: Re: polling file operation in video1394
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <44CFB76B.1040407@s5r6.in-berlin.de>
References: <1154325014.3914.36.camel@pisces.mit.edu>
	<44CFB76B.1040407@s5r6.in-berlin.de>
Date: Tue, 01 Aug 2006 18:23:37 -0400
Message-Id: <1154471017.4730.30.camel@virgo.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2006-08-01 at 22:19 +0200, Stefan Richter wrote:
> 
> If the patch works for you and the legal requirements in 
> linux/Documentation/SubmittingPatches part "11) Sign your work" apply, 
> please add a Signed-off-by line.
> 

Okay, I'll resubmit shortly, following those guidelines.

> 
> I think you need mutual exclusion between video1394_poll and 
> video1394_release, if not more. Currently, video1394 uses the Big Kernel 
> Lock, i.e. lock_kernel() / unlock_kernel(), as top-level mutex in 
> video1394_ioctl, video1394_mmap, and video1394_release. Note that the 
> necessity to sleep in video1394_poll, i.e. by way of poll_wait, could 
> make locking difficult to do properly. Or at least this is what I can 
> see based on my nearly nonexisting knowledge of video1394. I never even 
> use video1394 myself.

Yes, the sleep worried me also, but it looked into the matter, and
poll_wait() actually doesn't sleep -- it just adds the waitq to a list
to be slept upon later.  So there no danger of calling lock_kernel()
around it.  I found some places elsewhere in the kernel that do a
similar thing.  I'll resubmit the patch after I test those changes.

Thanks for the feedback.

-David




