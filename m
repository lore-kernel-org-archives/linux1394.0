From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427002301.GO2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="2iBwrppp/7QCDedR"
Content-Disposition: inline
In-Reply-To: <20030426185214.GA7649@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 17:41:09 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

--2iBwrppp/7QCDedR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

> 
> Well, it worked once with cset 1.1130, somehow.
> The bug is that highmem_io is defined, so we branch at the end of
> initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> SHpnt->pci_dev is NULL...
> 
> Is there a better solution than this one?
> 

Remind me to wait atleast 1 hour after coming home from a cookout before
checking email, creating patches and sending them out all willy-nilly.

Here's a patch that actually compiles and works. It should fix your
problem, but let me know either way.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--2iBwrppp/7QCDedR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2.diff"

Index: drivers/ieee1394/sbp2.c
===================================================================
--- drivers/ieee1394/sbp2.c	(revision 909)
+++ drivers/ieee1394/sbp2.c	(working copy)
@@ -872,12 +872,17 @@
  */
 static int sbp2scsi_detect(Scsi_Host_Template *tpnt)
 {
+	struct Scsi_Host *scsi_host;
+	struct hpsb_host *host = hpsb_get_hostinfo_bykey(&sbp2_highlevel, (unsigned long)tpnt);
+
 	SBP2_DEBUG("sbp2scsi_detect");
 
 	/* Register our host with the SCSI stack. */
-	if (!scsi_register(tpnt, 0))
+	if (!(scsi_host = scsi_register(tpnt, 0)))
 		return 0;
 
+	scsi_set_pci_device(scsi_host, host->pdev);
+
 	tpnt->present = 1;
 
 	return tpnt->present;

--2iBwrppp/7QCDedR--



