From: Ben Collins <bcollins@debian.org>
Subject: Re: r1179 / r 1174 (sbp2) works again
Message-ID: <20040301202231.GE1078@phunnypharm.org>
References: <1078168075.28980.11.camel@paragon.slim>
Mime-Version: 1.0
In-Reply-To: <1078168075.28980.11.camel@paragon.slim>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 12:40:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 01, 2004 at 08:07:55PM +0100, Jurgen Kramer wrote:
> Just tested r1179 from SVN and it all works again without problems
> (except for my problematic CD-RW drive of course, which btw I can not
> get to live at all anymore).
> 
> Unplugging and plugging cables makes sbp2 keep on counting up the scsi
> adapter number. Ben, have you any idea when your proposed solution for
> this is in mainline or the mm tree? I think the hotplug script is
> getting confused with the high adapter numbers:

Probably never will. For some reason the scsi guys thing it's cool to
have it work like this.

> Mar  1 19:52:57 paragon scsi.agent[28033]: how to add device type= at
> /devices/pci0000:00/0000:00:1e.0/0000:02:0b.2/fw-host1/0030e001700104bf/0030e001700104bf-0/host8/8:0:0:0 ??

This, from what I've been told is a bug that the scsi device goes
through hotplug before the device is actually created. I think this is a
logic thing in how the driver base works.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



