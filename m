From: Ben Collins <bcollins@debian.org>
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
Message-ID: <20050709230656.GS29099@phunnypharm.org>
References: <200507091237.j69Cbtrv003425@einhorn.in-berlin.de> <1120922306.5008.5.camel@mulgrave>
Mime-Version: 1.0
In-Reply-To: <1120922306.5008.5.camel@mulgrave>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 16:07:05 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Bottomley <James.Bottomley@SteelEye.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Alright, I need some explanation on these changes to sbp2. Lots of things
ripped out.

I can understand that TYPE_RDC is what we had as TYPE_SDAD. Now, in our
tree for TYPE_RDC, we converted it to TYPE_DISK. We also did a lot of mode
conversions for DISK/RDC/ROM types.

My question is, why were the conversions all removed? The conversions, as
far as I know, are related to SBP protocol, and not SCSI, so why would the
SCSI maintainers feel the need to rip out an important part of the SBP2
driver? Note, this isn't really a SCSI device, or a scsi host controller.
It's a protocol translation layer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



