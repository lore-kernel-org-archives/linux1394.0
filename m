From: Jim Radford <radford@indigita.com>
Subject: ISO rx modes patch breaks backwards compatibility
Message-ID: <20031203012131.GA6988@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  2 16:22:00 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Alexander Neundorf <a.neundorf-work@gmx.net>

Hi Alexander,

The following patch breaks binary compatibility for my isoch apps that
use PACKET_PER_BUFFER_MODE.  It changed the size of the structure used
in the ioctl and more importantly changed the way one indicates
PACKET_PER_BUFFER_MODE.  Was this intentional?  If so, any suggestions
on how to write an app that will work with kernels both before and
after this patch goes in?

Thanks,
-Jim

Index: ohci1394.c
===================================================================
--- ohci1394.c  (revision 1078)
+++ ohci1394.c  (revision 1079)
@@ -1175,7 +1175,7 @@
        /* use buffer-fill mode, unless irq_interval is 1
           (note: multichannel requires buffer-fill) */

-       if (iso->irq_interval == 1 && iso->channel != -1) {
+       if (iso->dma_mode == HPSB_ISO_DMA_PACKET_PER_BUFFER && iso->channel != -1) {
                recv->dma_mode = PACKET_PER_BUFFER_MODE;
        } else {
                recv->dma_mode = BUFFER_FILL_MODE;



