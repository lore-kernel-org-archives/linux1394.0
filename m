From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201101311209.p0VC9stm017392@mercury.physics.adelaide.edu.au>
Subject: Re: [PATCH] firewire: nosy: should work on Power Mac G4 PCI too
Date: Mon, 31 Jan 2011 22:39:54 +1030 (CST)
In-Reply-To: <mailman.9190.1296470842.20795.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Jan 31,
	2011 10:47:22 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

Hi Stefan

Stefan Richter wrote:
> Jonathan Woithe pointed out that the first board generation of Power Mac
> G4 ("Yikes", those with PCI graphics) still had a PCILynx controller
> like their G3 predecessors (but not the later AGP models).

Note that I have not personally verified this so I don't know it to
immutably true.  I only recall being told it at some point.

Doing a quick google search, a

  http://lowendmac.com/roadapples/yikes.html

I find:

  The "Yikes!" Power Mac G4 is essentially a blue & white Power Mac G3 with
  a better CPU and the loss of the ADB port.

So if that's the case then there seems to be a reasonable chance that the
information I recall is correct.  It would be nice to find a technical spec
sheet of the Yikes G4 to confirm that it does indeed have a PCILynx firewire
chipset, but such a spec sheet is not easily found.

Regards
  jonathan



