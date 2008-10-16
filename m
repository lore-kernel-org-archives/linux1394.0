Date: Thu, 16 Oct 2008 15:51:59 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] Survive more than 256 bus resets
Message-ID: <20081016195159.GA3369@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 fw-transaction.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--

The "color" is used during the topology building after a bus reset,
hovever in "strut fw_node"s it is stored in a u8, but in struct fw_card
it is stored in an int.  When the value wraps in one struct, but not
the other, disaster strikes.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- ../for-next/fw-transaction.h	2008-10-07 13:43:46.000000000 -0400
+++ ./fw-transaction.h	2008-10-16 15:43:18.000000000 -0400
@@ -248,7 +248,7 @@ struct fw_card {
 	struct fw_node *local_node;
 	struct fw_node *root_node;
 	struct fw_node *irm_node;
-	int color;
+	u8 color; /* must be u8 to match the definition in struct fw_node */
 	int gap_count;
 	bool beta_repeaters_present;
 



