Message-Id: <200402192314.i1JNESUA009647@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest
 ieee1394 Drivers
In-Reply-To: <20040218015400.46520.qmail@web21412.mail.yahoo.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 15:21:06 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: securez1984@yahoo.com
Cc: linux1394-devel@lists.sourceforge.net

On 17 Feb, Secure Z wrote:
> ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
> ohci1394: fw-host0: Runaway loop while stopping context: ...

Could it help to boot with one or more of the usual suspect
kernel options: noacpi, noapic, nolapic?
-- 
Stefan Richter
-=====-=-=-- --=- =-=--
http://arcgraph.de/sr/




