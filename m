Subject: Re: use of pci_dma_sync_sg in  ir_tasklet_func
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.44.0211061707450.1470-100000@jeckle.adv>
References: <Pine.LNX.4.44.0211061707450.1470-100000@jeckle.adv>
Message-Id: <1036639628.3239.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 19:34:06 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-11-06 at 12:12, Matthew Spencer wrote:
> 
> Surely we only need to sync the dma buffer that we are reading from rather 
> than all 1000  packets worth as is achieved with the sync_sg function?
> 
Thanks for pointing this out. I have another issue I am looking at that
I have not yet narrowed down. So, I'll address this ASAP.





