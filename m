From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030426235104.GL2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030426233736.GK2774@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="eAbsdosE1cNLO4uF"
Content-Disposition: inline
In-Reply-To: <20030426233736.GK2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 17:09:14 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

--eAbsdosE1cNLO4uF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Apr 26, 2003 at 07:37:36PM -0400, Ben Collins wrote:
> > Well, it worked once with cset 1.1130, somehow.
> > The bug is that highmem_io is defined, so we branch at the end of
> > initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> > SHpnt->pci_dev is NULL...
> > 
> > Is there a better solution than this one?

Please give this a try.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--eAbsdosE1cNLO4uF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2.diff"

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 906)
+++ sbp2.c	(working copy)
@@ -990,6 +990,8 @@
 		return;
 	}
 
+	scsi_set_pci_device(scsi_host, host->pdev);
+
 	hi->scsi_host->max_id = SBP2SCSI_MAX_SCSI_IDS;
 
 	return;

--eAbsdosE1cNLO4uF--



