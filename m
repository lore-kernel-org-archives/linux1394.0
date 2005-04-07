Message-ID: <4255831C.8050100@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: [PATCH] ohci1394: debug log cosmetics
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  7 12:00:13 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Use the same print format when logging tlabels throughout ohci1394.c.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(Revision 1273)
+++ trunk/ohci1394.c	(Arbeitskopie)
@@ -2753,8 +2753,8 @@
  				       le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])>>16,
  				       d->ctx);
  			else
-				DBGMSG("Packet sent to node %d tcode=0x%X tLabel="
-				       "0x%02X ack=0x%X spd=%d dataLength=%d ctx=%d",
+				DBGMSG("Packet sent to node %d tcode=0x%X tLabel=%d "
+				       "ack=0x%X spd=%d dataLength=%d ctx=%d",
  				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])>>16)&0x3f,
  				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>4)&0xf,
  				       (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])>>10)&0x3f,
@@ -2762,8 +2762,8 @@
  				       le32_to_cpu(d->prg_cpu[d->sent_ind]->data[3])>>16,
  				       d->ctx);
  		else
-			DBGMSG("Packet sent to node %d tcode=0x%X tLabel="
-			       "0x%02X ack=0x%X spd=%d data=0x%08X ctx=%d",
+			DBGMSG("Packet sent to node %d tcode=0x%X tLabel=%d "
+			       "ack=0x%X spd=%d data=0x%08X ctx=%d",
                                  (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[1])
                                          >>16)&0x3f,
                                  (le32_to_cpu(d->prg_cpu[d->sent_ind]->data[0])




