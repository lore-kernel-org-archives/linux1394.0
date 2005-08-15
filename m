From: Nishanth Aravamudan <nacc@us.ibm.com>
Subject: [-mm PATCH 21/32] ieee1394: fix-up schedule_timeout() usage
Message-ID: <20050815182254.GX2854@us.ibm.com>
References: <20050815180514.GC2854@us.ibm.com>
Mime-Version: 1.0
In-Reply-To: <20050815180514.GC2854@us.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 15 11:24:36 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org, scjody@steamballoon.com
Cc: akpm@osdl.org, linux1394-devel@lists.sourceforge.net

Description: Use schedule_timeout_interruptible() instead of
set_current_state()/schedule_timeout() to reduce kernel size.

Signed-off-by: Nishanth Aravamudan <nacc@us.ibm.com>

---

 drivers/ieee1394/amdtp.c |    3 +--
 1 files changed, 1 insertion(+), 2 deletions(-)

diff -urpN 2.6.13-rc5-mm1/drivers/ieee1394/amdtp.c 2.6.13-rc5-mm1-dev/drivers/ieee1394/amdtp.c
--- 2.6.13-rc5-mm1/drivers/ieee1394/amdtp.c	2005-08-07 09:57:27.000000000 -0700
+++ 2.6.13-rc5-mm1-dev/drivers/ieee1394/amdtp.c	2005-08-08 15:04:47.000000000 -0700
@@ -320,8 +320,7 @@ static void ohci1394_stop_it_ctx(struct 
 			if ((control & OHCI1394_CONTEXT_ACTIVE) == 0)
 				break;
 
-			set_current_state(TASK_INTERRUPTIBLE);
-			schedule_timeout(1);
+			schedule_timeout_interruptible(1);
 		}
 	}
 }



