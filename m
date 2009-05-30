Date: Sat, 30 May 2009 15:02:16 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 3/3] Remove an unused struct member
In-Reply-To: <tkrat.4c8936b0194894f8@s5r6.in-berlin.de>
Message-ID: <tkrat.a58d15eb183364ed@s5r6.in-berlin.de>
References: <tkrat.4c8936b0194894f8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.h |    1 -
 1 files changed, 0 insertions(+), 1 deletions(-)

diff --git a/src/fw.h b/src/fw.h
index 04e2b06..c9596fd 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -71,7 +71,6 @@ struct request_closure {
 	void *data;
 	size_t length;
 	unsigned long tag;
-	struct raw1394_reqhandle reqhandle;
 };
 
 struct allocation;
-- 
1.6.0.6


-- 
Stefan Richter
-=====-==--= -=-= ====-
http://arcgraph.de/sr/




