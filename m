Message-ID: <42558B72.5040408@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: [PATCH] ohci1394: tlabels misprinted in DBGMSG
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  7 12:35:48 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

dma_rcv_tasklet()'s debug logging took tlabels from a wrong place.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(Revision 1273)
+++ trunk/ohci1394.c	(Arbeitskopie)
@@ -2691,7 +2691,7 @@
  				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f,
  				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>21)&0x3,
  				tcode, length, d->ctx,
-				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>10)&0x3f);
+				(cond_le32_to_cpu(d->spb[0], ohci->no_swap_incoming)>>10)&0x3f);

  			ack = (((cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>16)&0x1f)
  				== 0x11) ? 1 : 0;




