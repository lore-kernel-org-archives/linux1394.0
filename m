Date: Sat, 15 Feb 2014 17:20:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20140215172032.0d7db90c@stein>
In-Reply-To: <1392472696-7027-1-git-send-email-peter@hurleysoftware.com>
References: <20140215005432.48f78593@stein>
	<1392472696-7027-1-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 15 Peter Hurley wrote:
> On 02/14/2014 06:54 PM, Stefan Richter wrote:> On Feb 14 Peter Hurley wrote:
> >> I disagree that the workqueue subsystem guarantees one and only one
> >> execution context per work if the work is recycled (ie., the work function
> >> is changed at some point after the work is first queued).
> > 
> > Well, if that's the case, a fundamental assumption in fw-core's and
> > fw-sbp2's way of using workqueues goes out the window indeed.  Could be
> > fixed rather easily though.

Or rather, when an actual fix was written, it will likely look as if it
had been an easy one.

> Hi Stefan,
> 
> Below is a test driver (worktest.ko) which shows that a recycled work
> can run concurrently with itself.
> 
> The test driver:
> 1. sets the work function to 'fw_device_shutdown'
> 2. schedules that work
> 3. starts the 'recycle' delayed work
> 
> 4. when 'recycle' runs,
> 5.   the work is recycled to 'fw_device_update'
> 6.   schedules that work
> 
> 7. when 'fw_device_update' runs,
> 8.   a diagnostic is printed
> 
> This is the output on my 3.14-rc1 dev machine:
>   Feb 15 08:28:09 thor kernel: [ 5493.860752] [worktest] fw_device_shutdown running
>   Feb 15 08:28:09 thor kernel: [ 5493.864059] [worktest] queued fw_device_update
>   Feb 15 08:28:09 thor kernel: [ 5493.864066] [worktest] fw_device_update concurrent
> 
> Regards,
> Peter Hurley
> 
> --- %< ---
> 
> --- /dev/null	2014-02-15 06:56:51.577559256 -0500
> +++ Makefile	2014-02-15 08:31:05.768379326 -0500
> @@ -0,0 +1,14 @@
[...]

I haven't tried your testcase yet.  But glancing over kernel/workqueue.c
for comments or code which is aligned with what you describe, I now learned
that indeed (1.) a struct work instance's address and (2.) the value of
this instance's func member are used to determine a work's identity when a
work is to be queued.

This workqueue behavior was implemented in linux 3.9-rc1 (released in
March 2013) and presumably in a few stable branches of that time:
https://git.kernel.org/linus/a2c1c57be8d9

To summarize:  A workqueue user who needs non-reentrance, such as
drivers/firewire/{core-cdev,core-device,ohci,sbp2}.c, must not use
PREPARE_WORK or PREPARE_DELAYED_WORK after a work was queued for the first
time.  Yet core-device and sbp2 do so.
-- 
Stefan Richter
-=====-====- --=- -====
http://arcgraph.de/sr/



