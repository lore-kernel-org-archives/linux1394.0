From: Bill Fink <billfink@mindspring.com>
Subject: Re: sbp2: initial bus scan gone
Message-Id: <20030427115603.5575cb8d.billfink@mindspring.com>
In-Reply-To: <20030427013934.GV2774@phunnypharm.org>
References: <200304270030.h3R0TxVO012036@hirsch.in-berlin.de>
	<20030427013934.GV2774@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 27 08:57:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

On Sat, 26 Apr 2003, Ben Collins wrote:

> On Sun, Apr 27, 2003 at 02:30:29AM +0200, Stefan Richter wrote:
> > I just tested the current sbp2 of the 2.4 branch and noticed that
> > the initial SCSI bus scan is not performed anymore. This
> > behaviour has been changed by the Rev 906 update. Bug or feature?
> 
> Currently it is a "consequence". Prior to 906, sbp2 could cause oopses
> very frequently because it did not interface well with the limited
> hotplug features of the scsi subsystem in 2.4.
> 
> To get around that, the new logic doesn't autoscan on sbp2 load, so you
> need to use the infamous rescan-scsi-bus.sh scipt. I plan on trying to
> fix this sometime soon, but for now it was better to get sbp2 stable.

This seems a major step backwards to me.  We were just discussing
recently the possibility of _directly_ booting from a root file system
on a FireWire disk which would require sbp2 being built into the kernel.
If I understand this change correctly, it would make such booting
impossible.

Also, from my personal experience and following the ieee1394 user and
devel mailing lists, it doesn't seem that there are any significant
stability problems with the sbp2 driver.

I think a better course would have been a kernel compile time option
to disable the initial SCSI bus scan for anyone who might want to do
so, but with the default being to perform the scan.

						-Bill



