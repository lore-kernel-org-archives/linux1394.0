From: Ben Collins <bcollins@debian.org>
Subject: Re: New sysfs features for ieee1394
Message-ID: <20040219182406.GP456@phunnypharm.org>
References: <20040219155737.GM456@phunnypharm.org> <1077209385.6384.57.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1077209385.6384.57.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 10:46:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> Would it be possible to default this to 1 for certain types of unit
> directories?  Maybe have an "ignore_driver_default" attribute for
> classes of unit directories.  This would be handy for sbp2 for the
> situation where a device is attached that ieee1394 hasn't seen yet and
> the user doesn't want his/her systems fighting each other to login as
> soon as it is attached.
> 
> I can see some people wanting their systems to automatically login to
> sbp2 devices when they are attached and I can see other people wanting
> the exact opposite.

Sounds like a good idea. I am adding it as a module parameter, and it
will also be modifiable through /sys/bus/ieee1394/ignore_drivers. This
will be used as the default for ud->ignore_driver on newly created unit
directories, so changing it will not affect existing unit directories.

> For the sbp2 case, would it be possible to make the sbp2 driver have
> more of a login on demand type operation?  What I'm thinking is that
> sbp2 briefly logs in to get the device characteristics for the SCSI
> layer, then logs back out.  When the SCSI layer sends a command to the
> device, sbp2 logs back in, performs the command, and logs back out. 
> When a partition is mounted or associated device node it opened, sbp2
> logs in and stays logged in until, the partition is unmounted or the
> device node is closed.  I had started looking into something like this
> very briefly and noticed that the SCSI code has a command (primarily for
> removable media drives I think) that could be used to determine when
> sbp2 should log in and stay logged in.

Don't think we can do this. When you register with the scsi layer, it
automatically causes a partition table read, and if we log out, nothing
guarantees that the partition table wont change before we try to access
the device for the first time.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



