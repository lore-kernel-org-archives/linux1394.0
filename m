Subject: [patch 1/2] ieee1394/sbp2: use ssleep() instead of schedule_timeout()
From: domen@coderock.org
Message-Id: <20050111232612.A53C41F225@trashy.coderock.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 11 15:27:15 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, domen@coderock.org, nacc@us.ibm.com


Description: Use ssleep() instead of schedule_timeout() to guarantee the task
delays as expected. The existing code should not really need to run in
TASK_INTERRUPTIBLE, as there is no check for signals (or even an early return
value whatsoever). ssleep() takes care of these issues.

Signed-off-by: Nishanth Aravamudan <nacc@us.ibm.com>
Signed-off-by: Domen Puncer <domen@coderock.org>
---


 kj-domen/drivers/ieee1394/sbp2.c |    3 +--
 1 files changed, 1 insertion(+), 2 deletions(-)

diff -puN drivers/ieee1394/sbp2.c~msleep-drivers_ieee1394_sbp2 drivers/ieee1394/sbp2.c
--- kj/drivers/ieee1394/sbp2.c~msleep-drivers_ieee1394_sbp2	2005-01-10 18:00:54.000000000 +0100
+++ kj-domen/drivers/ieee1394/sbp2.c	2005-01-10 18:00:54.000000000 +0100
@@ -902,8 +902,7 @@ alloc_fail:
 	 * connected to the sbp2 device being removed. That host would
 	 * have a certain amount of time to relogin before the sbp2 device
 	 * allows someone else to login instead. One second makes sense. */
-	set_current_state(TASK_INTERRUPTIBLE);
-	schedule_timeout(HZ);
+	ssleep(1);
 
 	/*
 	 * Login to the sbp-2 device
_



