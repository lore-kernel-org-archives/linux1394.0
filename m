Message-Id: <200305072340.h47NeEnA001998@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: tiny ohci->max_packet_size
In-Reply-To: <20030507211042.GC679@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  7 16:41:08 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

On  7 May, Ben Collins wrote:
> On Wed, May 07, 2003 at 11:30:10PM +0200, Stefan Richter wrote:
>> May  5 17:12:18 hihi kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[12] MMIO=[cfff6800-cfff6fff]  Max Packet=[2]
> Only a bogus BusOptions block would cause this problem. IOW, the card is
> buggy.

Maybe the manufacturer understood he had to put '2' in there for
'S400', instead of e.g. '2048'.
-- 
Stefan Richter
-=====-=--== -=-= -=---
http://arcgraph.de/sr/




