Subject: Re: [ieee1394] Consolidate driver registering
From: Ben Collins <ben.collins@ubuntu.com>
In-Reply-To: <4565FA2E.3000802@s5r6.in-berlin.de>
References: <1164308388.5331.83.camel@gullible>
	<4565FA2E.3000802@s5r6.in-berlin.de>
Date: Thu, 23 Nov 2006 14:58:38 -0500
Message-Id: <1164311918.5331.92.camel@gullible>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2006-11-23 at 20:44 +0100, Stefan Richter wrote:
> Ben Collins wrote:
> > This patch consolidates some bookkeeping for driver registering. It
> > closely models what pci_register_driver() does. The main addition is
> > that the owner of the driver is set, so we get a proper symlink
> > for /sys/bus/ieee1394/driver/*/module.
> 
> There is already a patch by Olaf Hering in linux1394-git which adds the
> module link:
> http://git2.kernel.org/git/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commit;h=21c8c1125aab991542283a59a5e8d31c5dfa81de
> But...
> 
> > Also moves setting of name and bus type into nodemgr.
> 
> ...this makes sense.

Can you revert that patch in preference to mine? Seems to make more
sense to keep things in one place, nice and tidy. It's also consistent
with other busses in the kernel that have this sort of registering
paradigm.

> So, is the API free for change now, like most other in-kernel APIs?

Kernel side API is never stable :) Seriously, any modules that consider
themselves stable enough to depend on a stable ieee1394 kernel side API,
need to be in our tree anyway.



