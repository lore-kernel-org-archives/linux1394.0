From: "Luiz Fernando N. Capitulino" <lcapitulino@terra.com.br>
Subject: [PATCH] - fix a bug in ieee1394/sbp2.c.
Message-ID: <20040528164958.GC1516@tirion.prodam>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 28 16:03:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, lcapitulino@terra.com.br

 Hi,

 In drivers/ieee1394/sbp2.c::sbp2_start_device() line 879
the memory for `scsi_id' is freed before the call to
list_del(), thus list_del() will handle a NULL pointer.

 The patch bellow fixes that (only compiled, lack of
hardware).

 Signed-off by: Luiz Capitulino <lcapitulino@terra.com.br>


 drivers/ieee1394/sbp2.c |    4 ++--
 1 files changed, 2 insertions(+), 2 deletions(-)


diff -X dontdiff -Nparu a/drivers/ieee1394/sbp2.c a~/drivers/ieee1394/sbp2.c
--- a/drivers/ieee1394/sbp2.c	2004-05-10 13:25:46.000000000 -0300
+++ a~/drivers/ieee1394/sbp2.c	2004-05-28 13:30:27.000000000 -0300
@@ -876,10 +876,10 @@ alloc_fail:
 			SBP2_DMA_FREE("login FIFO DMA");
 		}
 
-		kfree(scsi_id);
-
 		list_del(&scsi_id->scsi_list);
 
+		kfree(scsi_id);
+
 		SBP2_ERR ("Could not allocate memory for scsi_id");
 
 		return -ENOMEM;
-- 
Luiz Fernando N. Capitulino
<http://www.telecentros.sp.gov.br>



