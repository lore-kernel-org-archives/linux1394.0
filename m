From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427012432.GU2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org> <20030427004547.GA15588@suse.de> <20030427005001.GQ2774@phunnypharm.org> <20030427011516.GA16787@suse.de>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="lteA1dqeVaWQ9QQl"
Content-Disposition: inline
In-Reply-To: <20030427011516.GA16787@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 18:42:08 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

--lteA1dqeVaWQ9QQl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

> It seems to be ok in ->add_host, but scsi_detect has a different *host

My thinko. Add this on top of it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--lteA1dqeVaWQ9QQl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2.diff"

Index: drivers/ieee1394/sbp2.c
===================================================================
--- drivers/ieee1394/sbp2.c	(revision 910)
+++ drivers/ieee1394/sbp2.c	(working copy)
@@ -873,7 +873,7 @@
 static int sbp2scsi_detect(Scsi_Host_Template *tpnt)
 {
 	struct Scsi_Host *scsi_host;
-	struct hpsb_host *host = hpsb_get_hostinfo_bykey(&sbp2_highlevel, (unsigned long)tpnt);
+	struct sbp2scsi_host_info *hi = hpsb_get_hostinfo_bykey(&sbp2_highlevel, (unsigned long)tpnt);
 
 	SBP2_DEBUG("sbp2scsi_detect");
 
@@ -881,7 +881,7 @@
 	if (!(scsi_host = scsi_register(tpnt, 0)))
 		return 0;
 
-	scsi_set_pci_device(scsi_host, host->pdev);
+	scsi_set_pci_device(scsi_host, hi->host->pdev);
 
 	tpnt->present = 1;
 

--lteA1dqeVaWQ9QQl--



