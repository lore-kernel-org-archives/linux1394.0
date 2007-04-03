Date: Tue, 3 Apr 2007 13:00:47 -0700
From: Randy Dunlap <randy.dunlap@oracle.com>
Subject: [PATCH 2.6.21-rc5-mm4] ieee1394_core printk format
Message-Id: <20070403130047.5d6f9170.randy.dunlap@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: akpm <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

From: Randy Dunlap <randy.dunlap@oracle.com>

Fix printk format string:
drivers/ieee1394/ieee1394_core.c:702: warning: format '%d' expects type 'int', but argument 2 has type 'size_t'

Signed-off-by: Randy Dunlap <randy.dunlap@oracle.com>
---
 drivers/ieee1394/ieee1394_core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- linux-2.6.21-rc5-mm4.orig/drivers/ieee1394/ieee1394_core.c
+++ linux-2.6.21-rc5-mm4/drivers/ieee1394/ieee1394_core.c
@@ -699,7 +699,7 @@ static size_t packet_size_to_data_size(s
 		ret = buffer_size;
 
 	if (unlikely(ret + header_size != packet_size))
-		HPSB_ERR("unexpected packet size %d (tcode %d), bug?",
+		HPSB_ERR("unexpected packet size %zd (tcode %d), bug?",
 			 packet_size, tcode);
 	return ret;
 }



