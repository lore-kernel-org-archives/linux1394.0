From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2: initial bus scan gone
Message-ID: <20030428221042.GJ20083@phunnypharm.org>
References: <200304270030.h3R0TxVO012036@hirsch.in-berlin.de> <20030427013934.GV2774@phunnypharm.org> <20030427115603.5575cb8d.billfink@mindspring.com> <20030427163621.GY2774@phunnypharm.org> <20030428155650.07dd6d69.billfink@mindspring.com> <20030428213110.GC7872@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030428213110.GC7872@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 28 15:32:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: Bill Fink <billfink@mindspring.com>, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

On Mon, Apr 28, 2003 at 11:31:10PM +0200, Olaf Hering wrote:
>  On Mon, Apr 28, Bill Fink wrote:
> 
> > Hi Ben,
> > 
> > On Sun, 27 Apr 2003, Ben Collins wrote:
> > 
> > > > Also, from my personal experience and following the ieee1394 user and
> > > > devel mailing lists, it doesn't seem that there are any significant
> > > > stability problems with the sbp2 driver.
> > > 
> > > Using the old sbp2:
> > > 
> > >  - Load ohci1394
> > >  - Load sbp2
> > >  - Unload ohci1394
> > >  - ls /proc/scsi/sbp2
> > > 
> > > Instant crash. There's a dozen other combinations, some of which include
> > > devfs.
> > 
> > This seems a rather artificial case for normal usage, although I admit
> > that for driver correctness this definitely shouldn't crash.
> 
> ohci1394 usage count is 0 all the time, rmmod will unload the module.
> I hope that is fixed now.

In actuality, sbp2's usage count goes up when a disk is mounted, which
is correct, but ohci1394's usage count does not. IMO, the host adapter
to the disk also needs to increment usage count in this case. However,
the scsi subsystem doesn't seem to have a way for us to get a callback
when the disk's usage is incremented.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



