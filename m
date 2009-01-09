Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous
	resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4965D58E.1050606@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
	<4965D58E.1050606@s5r6.in-berlin.de>
Date: Fri, 09 Jan 2009 12:05:01 -0800
Message-Id: <1231531501.3434.9.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2009-01-08 at 11:29 +0100, Stefan Richter wrote:
> David Moore wrote:
> > BUG: unable to handle kernel NULL pointer dereference at 0000000000000000
> ...
> > Pid: 24868, comm: lt-grab_gray_im Tainted: G        W 2.6.27.7-134.dcm.fc10.x86_64 #1
> ...
> > Call Trace:
> >  [<ffffffffa00499cc>] ? shutdown_resource+0x14/0x2d [firewire_core]
> >  [<ffffffff81166e2b>] idr_for_each+0x6f/0xb0
> >  [<ffffffffa00499b8>] ? shutdown_resource+0x0/0x2d [firewire_core]
> >  [<ffffffff810b8e09>] ? virt_to_head_page+0x31/0x41
> >  [<ffffffff81031023>] ? need_resched+0x1e/0x28
> >  [<ffffffffa004995e>] fw_device_op_release+0xb5/0x10f [firewire_core]
> ...
> 
> IIRC some recent kernels had buggy IDR code.  The DRM subsystem and
> networking subsystem suffered from it for example.  Jarod, do you know
> if 2.6.27.7-134 has IDR issues?
> 

Bad news:  I'm still getting this same crash on 2.6.28 (from the test
branch) as well as the latest Fedora kernel 2.6.27.9-159.fc10.  Both are
x86_64 SMP.

It only happens when I allocate an iso resource with the ioctl and then
let it be freed automatically upon device close.  Then, the second,
third, or fourth time running that code, there is a crash upon closing
the device.  The crash never happens on the first run.  For this reason,
I suspect some type of memory corruption.

My current theory is there is a refcounting bug in the new code that
does client refcounting, causing memory corruption upon device close
with deferred free of the client.  I haven't found it yet though.

I will send some code to reproduce the crash shortly.

> Unless I'm missing something in this call trace, the NULL dereference
> was either r->release or r->release(), or...?  The latter shouldn't
> happen since I always set r->release before putting something into the
> idr, and the latter shouldn't happen if lib/idr.c works correctly...
> 

I added some code to check the above case, and no, that is not the
problem.

It seems that idr_for_each() is calling shutdown_resource() for a handle
that doesn't even exist.  For example, if my iso resource is given
handle 2, idr_for_each() calls the callback for handles 1 and 2, even
though handle 1 never existed.

-David




