Subject: Re: PCILynx question
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3F161E86.6040606@goingware.com>
References: <3F161E86.6040606@goingware.com>
Message-Id: <1058489268.13987.606.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 17:52:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-07-16 at 20:56, Michael D. Crawford wrote:
> How much is the PCILynx like the TI GPLynx2 (TSB12LV32) or TSB12LV01B chips?

One big difference between PCILynx and GP2Lynx (and TSB12LV01 for that
matter), is that PCILynx has a DMA engine (the PCLs) and the other two
only have FIFOs which must be directly handled by software.  The GP2Lynx
has a Data Mover port which could be made to look like a DMA engine with
a bunch of external circuitry (most likely implemented in an FPGA), but
it is only capable of one of iso tx, iso rx, async tx, or async rx
(sorry, no combinations).  Also the only way to do iso tx with the
GP2Lynx is via the data mover port.  The other data transfer modes work
with the internal FIFOs.

Another, more obvious, difference is that the PCILynx integrates with
the host system via the PCI bus, and the other 2 just sit on a raw
address/data bus.

One thing to note is that the TSB12LV01 chip is only compliant with IEEE
1394-1995, not IEEE 1394a-2000.  It does not support asynchronous
streams, which is required if you want to support IP over 1394.

For those interested, I have been working on a GP2Lynx driver for the
Linux 1394 stack.  Things that work: async tx/rx, iso rx (using the
rawiso interface only), async stream packets.  Iso tx is coded, but
untested, for one possible way of using the data mover port.  Different
hardware implementations will need different code for iso tx.  It
requires changes to Config.in and Makefile, and it has not been ported
to 2.5/2.6 yet.

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




