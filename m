From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: How can I help?
Message-ID: <20030606095132.A25848@morpheus>
References: <3EE02DD3.3040107@goingware.com>
Mime-Version: 1.0
In-Reply-To: <3EE02DD3.3040107@goingware.com>; from crawford@goingware.com on Fri, Jun 06, 2003 at 01:59:47AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 06:53:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Michael - Thanks for your offer of help. I am sure the other 1394
developers will be similarly grateful :).

I do have a suggestion of a project for you, if you are interested. I
have written a much-improved API for isochronous transmission on the
1394 bus called rawiso (isochronous mode is used for DV video, digital
cameras, and other high-bandwidth applications). Rawiso works great
but I've only written an implementation for the OHCI family of 1394
adapters. We are still missing a PCILynx implementation, and this is
holding us back in other areas (we have an older "legacy" API hanging
around that we cannot eliminate until rawiso works on PCILynx cards as
well as OHCI). I don't have any PCILynx hardware myself, and I won't
have the time for coding and testing this soon anyway.

I would call this a "medium-size" job. The OHCI rawiso implementation
is about 500 lines. Fortunately most of the necessary code already
exists in the PCILynx driver, in the form of the legacy isochronous
support. Most of this task would involve re-arranging that code to
support the improved rawiso API. You'd have to have a PCILynx card in
order to test the new code. It would be helpful to have a second card
you can use as a loopback to test against, or a piece of isochronous
equipment such as a DV video device.

If you are interested in this, let me know. Otherwise I'm sure there
are plenty of other useful 1394 projects to work on (sbp2, eth1394,
etc).

Regards,
Dan



