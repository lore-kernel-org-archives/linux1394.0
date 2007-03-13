Date: Wed, 14 Mar 2007 00:27:46 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/5] ieee1394: csr1212: warn on unreachable code
In-Reply-To: <tkrat.657deb536f191e39@s5r6.in-berlin.de>
Message-ID: <tkrat.f1d805b576036086@s5r6.in-berlin.de>
References: <tkrat.657deb536f191e39@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

We want bugs to show themselves.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

 drivers/ieee1394/csr1212.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)


Index: linux/drivers/ieee1394/csr1212.c
===================================================================
--- linux.orig/drivers/ieee1394/csr1212.c
+++ linux/drivers/ieee1394/csr1212.c
@@ -771,6 +771,7 @@ csr1212_generate_positions(struct csr121
 
 		default:
 			/* Should never get here */
+			WARN_ON(1);
 			break;
 		}
 
@@ -851,7 +852,8 @@ csr1212_generate_tree_subdir(struct csr1
 				break;
 			default:
 				/* Should never get here */
-				break; /* GDB breakpoint */
+				WARN_ON(1);
+				break;
 			}
 
 			value |= (a->key.id & CSR1212_KV_KEY_ID_MASK) <<
@@ -888,7 +890,8 @@ static void csr1212_fill_cache(struct cs
 		case CSR1212_KV_TYPE_IMMEDIATE:
 		case CSR1212_KV_TYPE_CSR_OFFSET:
 			/* Should never get here */
-			break; /* GDB breakpoint */
+			WARN_ON(1);
+			break;
 
 		case CSR1212_KV_TYPE_LEAF:
 			/* Don't copy over Extended ROM areas, they are


-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/




