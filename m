From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2, multiple hosts and logging out.
Message-ID: <20030804195740.GA2182@phunnypharm.org>
References: <20030803140633.GK23351@phunnypharm.org> <200308041931.h74JViIe009505@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200308041931.h74JViIe009505@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 13:00:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> > I'll get to it.
> 
> How should the sbp2 driver receive the trigger message? Should it
> read it from the sysfs interface?
> 
> I think it should be somehow implemented in a consistent manner
> across all hotpluggable buses. Usb-storage comes to mind, but
> also think about the already existing "software eject/insert" of
> the PCMCIA and CardBus subsystem.

What I was going to do would be more generic. I wanted a driver
connect/disconnect for each ud. Yes, it would be a sysfs file, and yes
it would fall along the lines of insert/remove.

Thing you have to remember is that we need to be able to do this on a ud
and a node level. If we are going to disconnect a device, we want to
trigger the node, which will have all of it's ud's released from
drivers. We may only want to trigger the ud to release (so some other
host can aquire it). We may want to trigger a ud to be re-scanned by the
drivers (without forcing a bus reset).



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



