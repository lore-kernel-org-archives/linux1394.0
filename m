From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: use of pci_dma_sync_sg in  ir_tasklet_func
Message-ID: <20021106224132.B6684@morpheus>
References: <Pine.LNX.4.44.0211061707450.1470-100000@jeckle.adv> <1036639628.3239.20.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1036639628.3239.20.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Nov 06, 2002 at 10:27:08PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 19:42:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

* Dan Dennedy (dan@dennedy.org) wrote:
> Thanks for pointing this out. I have another issue I am looking at
> that I have not yet narrowed down. So, I'll address this ASAP.

Beat you to it =). Actually, I switched dv1394 over to the PCI DMA
wrappers (dma_region) in dma.h/dma.c. This eliminates a bunch of
redundant code. I fixed the sync_sg() calls to only sync the current
frame (transmission) or packet (reception).

Regards,
Dan



