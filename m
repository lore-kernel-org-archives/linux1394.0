From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2: initial bus scan gone
Message-ID: <20030427171111.GA2774@phunnypharm.org>
References: <20030427115603.5575cb8d.billfink@mindspring.com> <200304271724.h3RHOXo9028587@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200304271724.h3RHOXo9028587@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 27 10:30:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: billfink@mindspring.com, linux1394-devel@lists.sourceforge.net

On Sun, Apr 27, 2003 at 07:25:03PM +0200, Stefan Richter wrote:
> On 27 Apr, Bill Fink wrote:
> > On Sat, 26 Apr 2003, Ben Collins wrote:
> >> To get around that, the new logic doesn't autoscan on sbp2 load, so you
> >> need to use the infamous rescan-scsi-bus.sh scipt.
> 
> Or /etc/hotplug/ieee1394.agent running that script or echo'ing
> into /proc itself.
> 
> > This seems a major step backwards to me.  We were just discussing
> > recently the possibility of _directly_ booting from a root file system
> > on a FireWire disk which would require sbp2 being built into the kernel.
> > If I understand this change correctly, it would make such booting
> > impossible.
> 
> Indeed. But couldn't that be accomplished easier in kernel 2.[56]
> instead of kernel 2.4?

Indeed, I think it may be very possible in 2.5.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



