From: Ben Collins <bcollins@debian.org>
Subject: Re: 200GB WD drive only 137GB usable
Message-ID: <20030313225700.GC563@phunnypharm.org>
References: <20030313222336.GB563@phunnypharm.org> <NDBBLGIKBJENLAMOLFHGCEDKBLAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGCEDKBLAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:59:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 13, 2003 at 02:43:58PM -0800, Mark Knecht wrote:
> Ah, interesting.
> 
> I found this on another box, not using the 911. It's Serial ATA stuff...
> 
> "Compliant with ATA/ATAPI-6 (LBA48, PIO Mode 0-4, DMA Mode 0-2, Ultra DMA/66
> Mode 0-4). "
> 
> I suppose this means you need an ATAPI-6 compliant device to get LBA48
> support?

LBA48 is not specific to Serial ATA. It's an addressing specification.
Whereas legacy IDE implementations use 32bit addressing (for
sector/head/cylinder), drivers > 127 (or is it really 137?) need the
extra addressing.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



