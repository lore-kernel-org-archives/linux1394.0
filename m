Message-Id: <20050707213011.376287000@homer>
From: domen@coderock.org
Subject: [patch 1/1] raw1394: fix sparse warnings (__nocast type)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  7 14:31:23 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=sparse-drivers_ieee1394_raw1394
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, Victor Fusco <victor@cetuc.puc-rio.br>, domen@coderock.org

From: Victor Fusco <victor@cetuc.puc-rio.br>


Fix the sparse warning "implicit cast to nocast type"

File/Subsystem: drivers/ieee1394/raw1394.c

Signed-off-by: Victor Fusco <victor@cetuc.puc-rio.br>
Signed-off-by: Domen Puncer <domen@coderock.org>

---
 raw1394.c |    2 +-
 1 files changed, 1 insertion(+), 1 deletion(-)

Index: quilt/drivers/ieee1394/raw1394.c
===================================================================
--- quilt.orig/drivers/ieee1394/raw1394.c
+++ quilt/drivers/ieee1394/raw1394.c
@@ -98,7 +98,7 @@ static struct hpsb_address_ops arm_ops =
 
 static void queue_complete_cb(struct pending_request *req);
 
-static struct pending_request *__alloc_pending_request(int flags)
+static struct pending_request *__alloc_pending_request(unsigned int __nocast flags)
 {
 	struct pending_request *req;
 

--



