From: Ben Collins <bcollins@debian.org>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
Message-ID: <20040217122924.GH559@phunnypharm.org>
References: <20040217064547.93940.qmail@web21405.mail.yahoo.com> <200402171211.i1HCBOw2001794@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402171211.i1HCBOw2001794@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 17 04:47:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: securez1984@yahoo.com, linux1394-devel@lists.sourceforge.net

On Tue, Feb 17, 2004 at 01:14:04PM +0100, Stefan Richter wrote:
> On 16 Feb, Secure Z wrote:
> > ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
> > ohci1394: fw-host0: Runaway loop while stopping context: ...
> > ohci1394: fw-host0: Runaway loop while stopping context: ...
> > ohci1394: fw-host0: Runaway loop while stopping context: ...
> > ohci1394: fw-host0: Runaway loop while stopping context: ...
> > ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]
> 
> Actually it is not a problem with the drive but with the OHCI
> host bus adapter. Note the bogus Max Packet=[65536]. This value
> is usually 2048 and certainly cannot exceed 4096 on S400
> interfaces.
> 
> Maybe you have more luck with the next subrelease of kernel 2.6.

Oooh, and even the OHCI revision is bogus (should be 1.0 or 1.1, but not
165.165).

I wonder if this is something broken in PCI, or maybe you should try
moving this card to another slot.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



