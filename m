From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: use of pci_dma_sync_sg in  ir_tasklet_func
In-Reply-To: <20021106223906.A6684@morpheus>
Message-ID: <Pine.LNX.4.44.0211071542320.1470-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  7 07:42:04 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net


On Wed, 6 Nov 2002, Dan Maas wrote:

> * Matthew Spencer (mxs@adv.sonybpe.com) wrote:
> > Surely we only need to sync the dma buffer that we are reading from
> > rather than all 1000 packets worth as is achieved with the sync_sg
> > function?
> 
> Yes, you're right. I just fixed it.
> 
> I can't test the fix since sync_sg() is a no-op on my machines, but I
> believe it should work OK. Let me know if it doesn't.
> 
> Regards,
> Dan
> 

Thanks for that Dan, it seems to be working fine now.
Regards,
Mat




*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



