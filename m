Message-Id: <200509101333.j8ADXlt8018515@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394/amdtp: undefined symbol
 schedule_timeout_interruptible
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 10 06:35:02 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, scjody@steamballoon.com

The following patch is derived from linux-2.6.13.1 and is intended
for svn.linux1394.org's trunk.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: amdtp.c
===================================================================
--- amdtp.c	(revision 1322)
+++ amdtp.c	(working copy)
@@ -320,7 +320,8 @@
 			if ((control & OHCI1394_CONTEXT_ACTIVE) == 0)
 				break;
 
-			schedule_timeout_interruptible(1);
+			set_current_state(TASK_INTERRUPTIBLE);
+			schedule_timeout(1);
 		}
 	}
 }





