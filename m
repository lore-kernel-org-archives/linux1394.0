From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427000922.GN2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030426233736.GK2774@phunnypharm.org> <20030426235104.GL2774@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="WfZ7S8PLGjBY9Voh"
Content-Disposition: inline
In-Reply-To: <20030426235104.GL2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 17:27:07 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

--WfZ7S8PLGjBY9Voh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

...

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--WfZ7S8PLGjBY9Voh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2.diff"

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 906)
+++ sbp2.c	(working copy)
@@ -872,12 +872,17 @@
  */
 static int sbp2scsi_detect(Scsi_Host_Template *tpnt)
 {
+	struct Scsi_Host *scsi_host;
+	struct hpsb_info *host = hpsb_get_hostinfo_bykey(&sbp2_highlevel, tpnt);
+
 	SBP2_DEBUG("sbp2scsi_detect");
 
 	/* Register our host with the SCSI stack. */
-	if (!scsi_register(tpnt, 0))
+	if ((scsi_host = scsi_register(tpnt, 0)))
 		return 0;
 
+	scsi_set_pci_device(scsi_host, host->pdev);
+
 	tpnt->present = 1;
 
 	return tpnt->present;

--WfZ7S8PLGjBY9Voh--



