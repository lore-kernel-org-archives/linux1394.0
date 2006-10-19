Subject: Re: Unnecessary BKL contention in video1394
From: Daniel Drake <ddrake@brontes3d.com>
In-Reply-To: <45378D59.4060200@s5r6.in-berlin.de>
References: <1161203487.28713.8.camel@systems03.lan.brontes3d.com>
	<45369E69.30007@s5r6.in-berlin.de>
	<1161263978.2845.6.camel@systems03.lan.brontes3d.com>
	<200610191527.42802.ak@suse.de>  <45378D59.4060200@s5r6.in-berlin.de>
Date: Thu, 19 Oct 2006 11:31:01 -0400
Message-Id: <1161271861.2845.12.camel@systems03.lan.brontes3d.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andi Kleen <ak@suse.de>, linux-kernel@vger.kernel.org

On Thu, 2006-10-19 at 16:36 +0200, Stefan Richter wrote:
> Thanks for the info. Daniel, do you want to resend a signed-off patch?
> And __video1394_ioctl and its wrapper video1394_ioctl can certainly be
> merged then.

Yep, I had already made that change locally. I will run it overnight on
several cameras just to be sure, and will send a patch tomorrow.

I also did some more investigation and straightened out my knowledge of
file_operations: release() can never be called while inside a read() or
ioctl(): This would imply that separate threads are in use, and the
driver's release() function is not called until *all* threads have
closed the fd.  In other words I'm now much more confident that this
patch is not removing any necessary locking.

Daniel





