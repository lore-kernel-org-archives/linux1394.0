From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: IRQ rate for DV
Message-ID: <20021024124403.A12115@morpheus>
References: <20021024153902.GN25518@phunnypharm.org> <Pine.LNX.4.44.0210241649260.1740-100000@jeckle.adv>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0210241649260.1740-100000@jeckle.adv>; from mxs@adv.sonybpe.com on Thu, Oct 24, 2002 at 04:53:53PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 09:45:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

* Matthew Spencer (mxs@adv.sonybpe.com) wrote:
> My major worry at the moment tho is that there are ~400 interupts
> per frame.  Is this the way it has to be, or have I not configured
> the OHCI/DV drivers properly?

Dan Dennedy and I discovered a problem with dv1394 on the receive
side. We are using a packet buffer that is much too small. That is why
you see so many interrupts. Dan D. is working on a fix now.

dv1394 transmit uses 2 interrupts per frame. rawiso could go even
lower depending on your buffer size.

Regards,
Dan



