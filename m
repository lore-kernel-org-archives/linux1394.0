Subject: [patch 2/2] dma.c - vfree() checking cleanups
From: domen@coderock.org
Message-Id: <20050111232615.C8FC81F225@trashy.coderock.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 11 15:27:15 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, domen@coderock.org, jlamanna@gmail.com


dma.c vfree() checking cleanups.

Signed-off by: James Lamanna <jlamanna@gmail.com>


Signed-off-by: Domen Puncer <domen@coderock.org>
---


 kj-domen/drivers/ieee1394/dma.c |   14 +++++---------
 1 files changed, 5 insertions(+), 9 deletions(-)

diff -puN drivers/ieee1394/dma.c~vfree-drivers_ieee1394_dma drivers/ieee1394/dma.c
--- kj/drivers/ieee1394/dma.c~vfree-drivers_ieee1394_dma	2005-01-10 18:00:59.000000000 +0100
+++ kj-domen/drivers/ieee1394/dma.c	2005-01-10 18:00:59.000000000 +0100
@@ -127,16 +127,12 @@ void dma_region_free(struct dma_region *
 		dma->dev = NULL;
 	}
 
-	if (dma->sglist) {
-		vfree(dma->sglist);
-		dma->sglist = NULL;
-	}
+	vfree(dma->sglist);
+	dma->sglist = NULL;
 
-	if (dma->kvirt) {
-		vfree(dma->kvirt);
-		dma->kvirt = NULL;
-		dma->n_pages = 0;
-	}
+	vfree(dma->kvirt);
+	dma->kvirt = NULL;
+	dma->n_pages = 0;
 }
 
 /* find the scatterlist index and remaining offset corresponding to a
_



