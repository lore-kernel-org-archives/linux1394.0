From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Linux1394-cvslog] rev 810 - branches/linux-2.4
Message-ID: <20030228222539.A30048@morpheus>
References: <E18ow65-0003Ua-00@zachery.phunnypharm.org> <20030301021410.GN2896@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030301021410.GN2896@phunnypharm.org>; from bcollins@debian.org on Fri, Feb 28, 2003 at 09:14:10PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 19:26:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

* Ben Collins (bcollins@debian.org) wrote:
> Are you sure this works? You merged over half of the GASP stuff that
> was in ohci1394 without the rest of what's in the ieee1394 layer. I
> don't see much of this merge that really is needed in 2.4.

The major changes were:

- add rawiso implementation
- allocate legacy ISO contexts on-demand
- switch to pci_pool allocation for DMA prgs
- handle unrecoverableError interrupt

which were all in trunk and AFAIK stable.

Yes, I did add the ASYNC_STREAM code to ohci1394.c, but it was only a
few extra lines and should do no harm since nobody will call it...

I was trying to get ohci1394.c as similar as possible in linux-2.4 and
trunk. (the only major difference now is the bus reset handling)

I am stuck with linux-2.4 branch for now, so I want it to be as
maintainable as possible. I'd like to back-port most of what works
from trunk to lessen the headaches of merging future patches.

Regards,
Dan



