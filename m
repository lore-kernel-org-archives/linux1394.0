Subject: Re: New Oops at boot with 2.6.3-mm1
From: Mark McPherson <mark@mahonia.com>
Reply-To: mark@mahonia.com
In-Reply-To: <20040219124728.GE456@phunnypharm.org>
References: <1077143358.2731.57.camel@mischief.mahonia.com>
	 <20040218145449.513a54b2.akpm@osdl.org>
	 <20040218230848.GB456@phunnypharm.org>
	 <1077150546.2577.16.camel@mischief.mahonia.com>
	 <20040219003158.GC456@phunnypharm.org>
	 <1077170365.2474.15.camel@mischief.mahonia.com>
	 <20040219124728.GE456@phunnypharm.org>
Message-Id: <1077214033.2568.42.camel@mischief.mahonia.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 10:13:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Thu, 2004-02-19 at 04:47, Ben Collins wrote:
> > I then rebooted the box with the external disk attached and powered up. 
> > Everything came up cleanly, the ext3 journal replayed, I ran e2fsck for
> > grins and all was well -- no data loss and no oops, nothing in the log
> > to remark on.
> > 
> > So this is pretty limited testing but I would say the two patches work
> > nicely for me.  Thanks a lot.  Anything else I can do for you?
> 
> Were the other two "oopses" actually BUG()'s from the fs layer? I can
> reproduce that. Problem is I have no idea how to cleanly push down to
> the VFS that a disk was removed while it was mounted so that it can be
> handled somewhat gracefully.
> 
> Any hints on this would be appreciated.

Hi Ben,

Yes, what I see are BUGs from the fs layer, not oops.  Sorry for the
misinformation.  Probably exactly what you have reproduced locally.

This morning I tried to repeat my earlier test.

I did the following:

--  Power up the external drive
--  Mount it (/dev/sda1)
--  Do a directory listing
--  Pull the IEEE1394 plug
--  Attempt another directory listing on the mount point
--  Cycle the power on the external drive while attached
--  Mount the drive on another mount point (now /dev/sdb1)
--  Do a directory listing

All this with the two patches in place. 

The disk attached, detached and reattached quite cleanly.  I provoked a
BUG (from fs/buffer.c) and a locked console/hung ls task only when I
attempted a directory listing after removing and reinserting the
Firewire plug while the disk was still mounted.  After doing that, I
cycled the power and mounted the disk as /dev/sdb1 on another mount
point.  It mounted cleanly, replayed the journal, and I had access to it
again.

It seemed to behave pretty reasonably given my mistreatment of it.







