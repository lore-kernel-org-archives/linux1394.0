From: Ben Collins <bcollins@debian.org>
Subject: Re: tiny ohci->max_packet_size
Message-ID: <20030507211042.GC679@phunnypharm.org>
References: <200305072129.h47LTVGU002973@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200305072129.h47LTVGU002973@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  7 14:41:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, May 07, 2003 at 11:30:10PM +0200, Stefan Richter wrote:
> Cut'n'paste from linux1394-user:
> 
> May  5 17:12:18 hihi kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[12] MMIO=[cfff6800-cfff6fff]  Max Packet=[2]

	/* Now get our max packet size */
	ohci->max_packet_size =
		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);

Only a bogus BusOptions block would cause this problem. IOW, the card is
buggy.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



