From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: use of pci_dma_sync_sg in  ir_tasklet_func
Message-ID: <Pine.LNX.4.44.0211061707450.1470-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 09:11:07 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

Thanks for modifying the dv1394 drivers to reduce the number of 
interrupts, this is working fine now.  The problem I am having is with the 
use of pci_dma_sync_sg in the tight loop in ir_tasklet_func.
This is called for every iteration of the loop, (250 times per tasklet 
schedule) before every call to frame_put_packet.  This is making my 
embedded system crawl with almost 100% frame loss.

Surely we only need to sync the dma buffer that we are reading from rather 
than all 1000  packets worth as is achieved with the sync_sg function?

Regards,
Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



