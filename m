From: Ben Collins <bcollins@debian.org>
Subject: Re: Linux-Firewire based IDE Raid System
Message-ID: <20030527104910.GB1237@phunnypharm.org>
References: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
Mime-Version: 1.0
In-Reply-To: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 27 04:41:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Laszlo Kiss <lkiss@deltaprime.com>
Cc: linux1394-devel@lists.sourceforge.net

> I envision the driver of the Adaptec 2400A card talking at the kernel
> level with the Firewire card driver directly. These connected drivers 
> would
> essentially perform protocol translation Firewire <--> RAID. The RAID
> storage would NOT need to appear to the local Linux system. In fact,
> I hope all I'd need is a netboot capable network card that loads just
> enough of the Linux system to accomplish the task at hand.

The RAID has to appear to the local Linux system else you have nothing
to translate.

In actuality what you need is an SBP-2 emulation driver. I've thought
about exactly this setup. No one has ever written the driver though.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



