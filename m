From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: use of pci_dma_sync_sg in  ir_tasklet_func
Message-ID: <20021106223906.A6684@morpheus>
References: <Pine.LNX.4.44.0211061707450.1470-100000@jeckle.adv>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0211061707450.1470-100000@jeckle.adv>; from mxs@adv.sonybpe.com on Wed, Nov 06, 2002 at 05:12:36PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 19:40:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel@lists.sourceforge.net

* Matthew Spencer (mxs@adv.sonybpe.com) wrote:
> Surely we only need to sync the dma buffer that we are reading from
> rather than all 1000 packets worth as is achieved with the sync_sg
> function?

Yes, you're right. I just fixed it.

I can't test the fix since sync_sg() is a no-op on my machines, but I
believe it should work OK. Let me know if it doesn't.

Regards,
Dan



