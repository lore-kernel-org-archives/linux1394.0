From: Ben Collins <bcollins@debian.org>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
Message-ID: <20040217121844.GG559@phunnypharm.org>
References: <20040217064547.93940.qmail@web21405.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20040217064547.93940.qmail@web21405.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 17 04:36:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Secure Z <securez1984@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
> PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
> PCI: Assigned IRQ 11 for device 0000:02:07.0
> PCI: Setting latency timer of device 0000:02:07.0 to 64
> ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
> ieee1394: Node manager called hpsb_create_hostinfo when hostinfo already exists
> ieee1394: NodeMgr: out of memory in add host

We need to figure out why you are getting this PHY Reg timeout. It seems
to be the root of the problem.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



