From: Ben Collins <bcollins@debian.org>
Subject: Re: Another must-fix: sbp2 and firewire hard disk crashes hard.
Message-ID: <20030606025721.GJ625@phunnypharm.org>
References: <1054770509.1198.79.camel@torrey.et.myrio.com> <3EDE870C.1EFA566C@digeo.com> <1054838369.1737.11.camel@torrey.et.myrio.com> <20030605175412.GF625@phunnypharm.org> <1054858724.3519.19.camel@torrey.et.myrio.com>
Mime-Version: 1.0
In-Reply-To: <1054858724.3519.19.camel@torrey.et.myrio.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 21:00:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Torrey Hoffman <thoffman@arnor.net>
Cc: Andrew Morton <akpm@digeo.com>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

On Thu, Jun 05, 2003 at 05:18:45PM -0700, Torrey Hoffman wrote:
> More on the ongoing SBP2 saga.
> 
> I've recompiled 2.5.70-bk9 with the same config except I turned off slab
> debugging and IO debugging.  It seemed better at first... The "node
> added" messages showed up this time, for instance.
> 
> I booted with the IDE-to-FW enclosure containing the small Fujitsu drive
> plugged in, and didn't get any crash or kernel errors during at
> startup.  I was able to fdisk the drive and run mkreiserfs.
> 
> So then I plugged in and turned on the IDE-to-FW enclosure with the
> Western Digital drive, and the kernel noticed it right away, without me
> even running the "rescan-firewire" script.
> 
> /proc/partitions was automatically updated with the partitions on both
> sda and sdb.  Looks good!  I was able to mount all the partitions, but
> when I tried to copy some files from one drive (a vfat partition) to the
> other (the new reiserfs partition) the copy hung for a while with IO
> errors. In a different terminal, running "ls" on the vfat partition
> produced IO errors as well.   Ctrl-C and killing the cp from another
> terminal seemed to have no effect.  But while I was writing this email,
> it eventually exited.

You don't need the scan-scsi-bus script in 2.5. That's only to help 2.4.

> It seems like the error recovery isn't as good as it should be.  I could
> hear the drive spinning down and spinning up repeatedly.  Not good :-(
> 
> Here's some of the resulting kernel log 
> (my dmesg ringbuffer is just full of "Jun  5 17:05:22 torrey kernel:
> FAT: bread(block 90082) in fat_access failed" messages now)

Try forcing the speed down to S100 or something. See if that helps any.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



