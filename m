From: Olaf Hering <olh@suse.de>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427014830.GB16787@suse.de>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org> <20030427004547.GA15588@suse.de> <20030427005001.GQ2774@phunnypharm.org> <20030427011516.GA16787@suse.de> <20030427012432.GU2774@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030427012432.GU2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 18:49:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sat, Apr 26, Ben Collins wrote:

> > It seems to be ok in ->add_host, but scsi_detect has a different *host
> 
> My thinko. Add this on top of it.

Yes, thanks, that fixed it.
I tried also current 2.5, and I can remove and add the drive, the
hotplug stuff works. 2.4 needs rescan_scsi_bus.

-- 
USB is for mice, FireWire is for men!



