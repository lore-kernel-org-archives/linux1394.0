From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 11/11] Fix indentiation and comments to match Linux 2.6 BK.
Message-ID: <20050201193406.GY18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:39:26 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Fix indentiation and comments to match Linux 2.6 BK.

Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: ieee1394/sbp2.c
===================================================================
--- ieee1394.orig/sbp2.c	2005-01-28 19:02:18.000000000 -0500
+++ ieee1394/sbp2.c	2005-01-31 15:42:02.000000000 -0500
@@ -360,7 +360,7 @@ static int sbp2util_down_timeout(atomic_
 	int i;
 
 	for (i = timeout; (i > 0 && atomic_read(done) == 0); i-= HZ/10) {
-		if (msleep_interruptible(100))
+		if (msleep_interruptible(100))	/* 100ms */
 			return(1);
 	}
 	return ((i > 0) ? 0:1);
Index: ieee1394/sbp2.h
===================================================================
--- ieee1394.orig/sbp2.h	2004-12-16 12:19:57.000000000 -0500
+++ ieee1394/sbp2.h	2005-01-31 15:42:02.000000000 -0500
@@ -52,15 +52,15 @@ struct sbp2_command_orb {
 	u8 cdb[12];
 };
 
-#define SBP2_LOGIN_REQUEST			0x0
-#define SBP2_QUERY_LOGINS_REQUEST		0x1
+#define SBP2_LOGIN_REQUEST		0x0
+#define SBP2_QUERY_LOGINS_REQUEST	0x1
 #define SBP2_RECONNECT_REQUEST		0x3
-#define SBP2_SET_PASSWORD_REQUEST		0x4
-#define SBP2_LOGOUT_REQUEST			0x7
+#define SBP2_SET_PASSWORD_REQUEST	0x4
+#define SBP2_LOGOUT_REQUEST		0x7
 #define SBP2_ABORT_TASK_REQUEST		0xb
-#define SBP2_ABORT_TASK_SET			0xc
+#define SBP2_ABORT_TASK_SET		0xc
 #define SBP2_LOGICAL_UNIT_RESET		0xe
-#define SBP2_TARGET_RESET_REQUEST		0xf
+#define SBP2_TARGET_RESET_REQUEST	0xf
 
 #define ORB_SET_LUN(value)                      (value & 0xffff)
 #define ORB_SET_FUNCTION(value)                 ((value & 0xf) << 16)



