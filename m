Message-Id: <200402171211.i1HCBOw2001794@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest
 ieee1394 Drivers
In-Reply-To: <20040217064547.93940.qmail@web21405.mail.yahoo.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 17 04:16:03 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: securez1984@yahoo.com
Cc: linux1394-devel@lists.sourceforge.net

On 16 Feb, Secure Z wrote:
> ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: Runaway loop while stopping context: ...
> ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[30000800-30000fff]  Max Packet=[65536]

Actually it is not a problem with the drive but with the OHCI
host bus adapter. Note the bogus Max Packet=[65536]. This value
is usually 2048 and certainly cannot exceed 4096 on S400
interfaces.

Maybe you have more luck with the next subrelease of kernel 2.6.
-- 
Stefan Richter
-=====-=-=-- --=- =---=
http://arcgraph.de/sr/




