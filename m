From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 200GB WD drive only 137GB usable
Message-ID: <NDBBLGIKBJENLAMOLFHGMEDMBLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030313225700.GC563@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 15:17:07 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

>
> LBA48 is not specific to Serial ATA. It's an addressing specification.
> Whereas legacy IDE implementations use 32bit addressing (for
> sector/head/cylinder), drivers > 127 (or is it really 137?) need the
> extra addressing.
>

I understood that. I just didn't want anyone to think that I found a 1394
bridge that supported LBA48.

This support does exist on at least an NEC USB 2.0 to EIDE bridge





