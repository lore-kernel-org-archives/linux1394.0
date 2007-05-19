Date: Sat, 19 May 2007 12:29:37 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
In-Reply-To: <4647F044.8000909@vandrovec.name>
Message-ID: <tkrat.a2763dcfc72c9ee2@s5r6.in-berlin.de>
References: <20070507021447.GA22197@vana.vc.cvut.cz>
	<200705102258.46443.dan@dennedy.org> <4647F044.8000909@vandrovec.name>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Vandrovec <petr@vandrovec.name>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On 13 May, Petr Vandrovec wrote:
>    while playing with libiec61883 I've noticed that async_send is broken 
> because it was doing copy_from_user(...., packet->data_size) before 
> packet->data_size was set to any useful value.  It got broken when 
> packet->allocated_data_size got introduced, as hpsb_alloc_packet does 
> not set packet->data_size anymore.  Patch attached.

Thanks. Committed to linux1394-2.6.git.  Will submit to upstream ASAP.

An in order to not trick myself again, I'll add this here for the next
merge round:


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: ieee1394: add comments in struct hpsb_packet

to clarify who is supposed to set what

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/ieee1394_core.h |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

Index: linux/drivers/ieee1394/ieee1394_core.h
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.h
+++ linux/drivers/ieee1394/ieee1394_core.h
@@ -37,7 +37,7 @@ struct hpsb_packet {
 		hpsb_unused, hpsb_queued, hpsb_pending, hpsb_complete
 	} __attribute__((packed)) state;
 
-	/* These are core internal. */
+	/* These are core-internal. */
 	signed char tlabel;
 	signed char ack_code;
 	unsigned char tcode;
@@ -62,11 +62,15 @@ struct hpsb_packet {
 	/* Store jiffies for implementing bus timeouts. */
 	unsigned long sendtime;
 
-	/* Sizes are in bytes. *data can be DMA-mapped. */
+	/* Core-internal.  */
 	size_t allocated_data_size;	/* as allocated */
+
+	/* Sizes are in bytes. To be set by caller of hpsb_alloc_packet. */
 	size_t data_size;		/* as filled in */
 	size_t header_size;		/* as filled in, not counting the CRC */
-	quadlet_t *data;
+
+	/* Buffers */
+	quadlet_t *data;		/* can be DMA-mapped */
 	quadlet_t header[5];
 	quadlet_t embedded_data[0];	/* keep as last member */
 };


-- 
Stefan Richter
-=====-=-=== -=-= =--==
http://arcgraph.de/sr/




