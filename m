From: Ben Collins <bcollins@debian.org>
Subject: Re: [Fwd: LaCie Big Disk Query]
Message-ID: <20031005132631.GD802@phunnypharm.org>
References: <1065235295.6884.29.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1065235295.6884.29.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  5 06:28:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, Oct 03, 2003 at 10:41:35PM -0400, Dan Dennedy wrote:
> -----Forwarded Message-----
> 
> > Subject: LaCie Big Disk Query
> > Date: 02 Oct 2003 16:04:42 +1000
> > 
> > Hi all,
> > 
> > This is my first time submitting anything to this list, so here goes:-
> > 
> > Does anybody have any experience in connecting a LaCie Big Disk to a
> > computer running Linux?
> > 
> > This box has USB and firewire 800 connections. I can talk quite happily
> > to the box through the USB1.2 port, but when I try to copy large files,
> > the whole system hangs after about 30GB. I can't see the drive at all
> > when I connect it via a firewire 400 or 800 interface.
> 
> Ben or other devs, what is the status of firewire 800 support

Things should just work. I've got an S800 LaCie 200gig drive hooked to
one of my test machines.

> Did you try running rescan-scsi-bus.sh? It won't automatically appear
> anymore on kernel 2.4 without a hotplug helper or the scsi_add_rem.patch
> on our website.
> what is the output of /proc/bus/ieee1394/devices?
> what are any relevant ieee1394 lines from dmesg or /var/log/messages?

Yeah, we need more info than "can't see".

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



