Subject: Re: New Oops at boot with 2.6.3-mm1
From: Mark McPherson <mark@mahonia.com>
Reply-To: mark@mahonia.com
In-Reply-To: <20040219003158.GC456@phunnypharm.org>
References: <1077143358.2731.57.camel@mischief.mahonia.com>
	 <20040218145449.513a54b2.akpm@osdl.org>
	 <20040218230848.GB456@phunnypharm.org>
	 <1077150546.2577.16.camel@mischief.mahonia.com>
	 <20040219003158.GC456@phunnypharm.org>
Message-Id: <1077170365.2474.15.camel@mischief.mahonia.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 18 22:05:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Wed, 2004-02-18 at 16:31, Ben Collins wrote:
> Ok, try this patch out (something I had already worked on but haven't
> commited yet). Hopefully this doesn't depend on anything else in my
> tree. NOTE: This is untested.
> 
> 
> ===== drivers/ieee1394/nodemgr.c 1.44 vs edited =====
> --- 1.44/drivers/ieee1394/nodemgr.c	Tue Feb 17 16:24:25 2004
> +++ edited/drivers/ieee1394/nodemgr.c	Wed Feb 18 19:29:23 2004

<snip>


Hi Ben,

This new patch applied cleanly.  It compiled without complaint.

No oops on bootup.

I ran the external disk through a little test process six times:

-- Mount the disk
-- Do a directory listing
-- Unmount the disk
-- Cycle the power
-- Repeat

Previously this provoked an oops.  Now it does not.  

Next I permuted the process slightly, repeating it six times again:

--  Mount the disk
--  Do a directory listing
--  Unmount the disk (leave it powered up though)
--  Yank the Firewire connector
--  Replace the Firewire connector
--  Repeat

Again, stable as a rock.  No oops, no anomalies in the log.

Next I mounted the disk and yanked the Firewire connector *without*
dismounting.  (The disk has no vital data on it.)  Then I replaced the
Firewire connector.  As expected this provoked lots of complaints and an
oops from (I think) the SCSI layer and ext3, but the log says SBP-2
reattached cleanly.  Cycling the power on the external disk provoked
more SCSI/ext3 complaints and another (different) oops, but again the
SBP-2 stuff reattached without complaint.

I then rebooted the box with the external disk attached and powered up. 
Everything came up cleanly, the ext3 journal replayed, I ran e2fsck for
grins and all was well -- no data loss and no oops, nothing in the log
to remark on.

So this is pretty limited testing but I would say the two patches work
nicely for me.  Thanks a lot.  Anything else I can do for you?

Cheers,
Mark



