From: Bill Fink <billfink@mindspring.com>
Subject: Re: sbp2: initial bus scan gone
Message-Id: <20030428160207.7baef7cc.billfink@mindspring.com>
In-Reply-To: <200304271724.h3RHOXo9028587@hirsch.in-berlin.de>
References: <20030427115603.5575cb8d.billfink@mindspring.com>
	<200304271724.h3RHOXo9028587@hirsch.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 28 13:03:05 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net

Hi Stefan,

On Sun, 27 Apr 2003, Stefan Richter wrote:

> On 27 Apr, Bill Fink wrote:
> > On Sat, 26 Apr 2003, Ben Collins wrote:
> >> To get around that, the new logic doesn't autoscan on sbp2 load, so you
> >> need to use the infamous rescan-scsi-bus.sh scipt.
> 
> Or /etc/hotplug/ieee1394.agent running that script or echo'ing
> into /proc itself.

Which also doesn't help with _direct_ booting from FireWire disks.

> > This seems a major step backwards to me.  We were just discussing
> > recently the possibility of _directly_ booting from a root file system
> > on a FireWire disk which would require sbp2 being built into the kernel.
> > If I understand this change correctly, it would make such booting
> > impossible.
> 
> Indeed. But couldn't that be accomplished easier in kernel 2.[56]
> instead of kernel 2.4?

I don't plan on running a development kernel on any of my production
systems, and AFAIK 2.6 hasn't been released yet, and based on past
experience I probably wouldn't use it until at least around 2.6.6.

						-Bill



