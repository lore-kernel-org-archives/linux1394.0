From: Ben Collins <bcollins@debian.org>
Subject: Re: tiny ohci->max_packet_size
Message-ID: <20030507231944.GE679@phunnypharm.org>
References: <20030507211042.GC679@phunnypharm.org> <200305072340.h47NeEnA001998@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200305072340.h47NeEnA001998@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  7 16:50:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, May 08, 2003 at 01:40:53AM +0200, Stefan Richter wrote:
> On  7 May, Ben Collins wrote:
> > On Wed, May 07, 2003 at 11:30:10PM +0200, Stefan Richter wrote:
> >> May  5 17:12:18 hihi kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[12] MMIO=[cfff6800-cfff6fff]  Max Packet=[2]
> > Only a bogus BusOptions block would cause this problem. IOW, the card is
> > buggy.
> 
> Maybe the manufacturer understood he had to put '2' in there for
> 'S400', instead of e.g. '2048'.

No, the 2 comes from:	1 << (x+1)

The x is the vendor's number, which is of an IEEE-1394 specified value.
In the case of 2, it means the vendor had 0 in that BusOption field.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



