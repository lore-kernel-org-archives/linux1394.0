From: Ben Collins <bcollins@debian.org>
Subject: 1394b support coming
Message-ID: <20030315153402.GC1681@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 15 07:36:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[7327360] MMIO=[1ff04000000-1ff040007ff]  Max Packet=[4096]

Thanks to TI, I have two of these S800 cards. My current work will be to
get 1394b support into the tree. If anyone has some prior work, or
work-in-progress, let me know. These are TSB82AA2 chipsets, dual-port
cards. I'm still waiting to get some actual S800 capable devices (LaCie
is posibly going to help with that).

Hopefully I can force some way to split up into a more diverse set of
bus's to test some of the 1394b things.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



