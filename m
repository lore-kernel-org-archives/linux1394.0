Date: Tue, 6 Nov 2007 16:08:19 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] add parameter to quiet error on device removal
Message-ID: <20071106210818.GB30452@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch adds a suppress_logout_warning parameter, which can be used
to prevent fw-sbp2 from logging an error when a logout command fails
(usually because the device was just powered off).

Signed-off-by: Jay Fenlason <fenlason@redhat.com>
 fw-sbp2.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- fw-sbp2.c.orig	2007-11-06 16:01:20.000000000 -0500
+++ fw-sbp2.c	2007-11-06 16:05:28.000000000 -0500
@@ -102,6 +102,13 @@
 	", override internal blacklist = " __stringify(SBP2_WORKAROUND_OVERRIDE)
 	", or a combination)");
 
+static int sbp2_param_suppress_logout_warning = 0;
+module_param_named(suppress_logout_warning, sbp2_param_suppress_logout_warning, bool, 0644);
+MODULE_PARM_DESC(suppress_logout_warning,
+		 "Suppress warnings when a logout request to a device fails "
+		 "(usually because the device is offline) "
+		 "(default = N, use Y to quiet the log)");
+
 /* I don't know why the SCSI stack doesn't define something like this... */
 typedef void (*scsi_done_fn_t)(struct scsi_cmnd *);
 
@@ -546,8 +553,10 @@
 	}
 
 	if (orb->base.rcode != RCODE_COMPLETE) {
-		fw_error("management write failed, rcode 0x%02x\n",
-			 orb->base.rcode);
+		if (   function != SBP2_LOGOUT_REQUEST
+		    || 0 == sbp2_param_suppress_logout_warning )
+			fw_error("management write failed, rcode 0x%02x\n",
+				 orb->base.rcode);
 		goto out;
 	}
 



