From: Ben Collins <bcollins@debian.org>
Subject: Re: trunk drivers freeze during/after init
Message-ID: <20040229135742.GA2416@phunnypharm.org>
References: <20040229032652.GC11537@phunnypharm.org> <200402291346.i1TDkB79014191@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402291346.i1TDkB79014191@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 06:13:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> But I wonder about the constructor callback. The initialization
> done in the ctor since rev 1166 was done in hpsb_alloc_packet()
> in rev 1165 and before, that is on a per packet basis. But the
> ctor callback is only used "when new pages are allocated by the
> cache". As far as I understand slab.c, the callback is called in
> cache_grow() only. Does that mean that packet->header/list/state/
> generation/refcnt are not initialized per packet anymore? Don't
> they need to be?

I can only find one other user of ctor's and it only did a memset.
Can you try the attached patch?


===== ieee1394_core.c 1.52 vs edited =====
--- 1.52/drivers/ieee1394/ieee1394_core.c	Sat Feb 28 14:16:23 2004
+++ edited/ieee1394_core.c	Sun Feb 29 08:54:23 2004
@@ -130,6 +130,13 @@
         if (packet == NULL)
                 return NULL;
 
+	packet->header = packet->embedded_header;
+
+	INIT_LIST_HEAD(&packet->list);
+	packet->state = hpsb_unused;
+	packet->generation = -1;
+	atomic_set(&packet->refcnt, 1);
+
         if (data_size) {
 		data_size = (data_size + 3) & ~3;
                 data = kmalloc(data_size + 8, GFP_ATOMIC);
@@ -1035,18 +1042,9 @@
 }
 
 
-static void hpsb_packet_ctor(void *__packet, kmem_cache_t *hpsb_pkt_cache, unsigned long flags)
+static void hpsb_packet_ctor(void *data, kmem_cache_t *hpsb_pkt_cache, unsigned long flags)
 {
-	struct hpsb_packet *packet = __packet;
-
-	memset(packet, 0, sizeof(*packet));
-
-	packet->header = packet->embedded_header;
-
-	INIT_LIST_HEAD(&packet->list);
-	packet->state = hpsb_unused;
-	packet->generation = -1;
-	atomic_set(&packet->refcnt, 1);
+	memset(data, 0, sizeof(struct hpsb_packet));
 }
 
 static int __init ieee1394_init(void)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



