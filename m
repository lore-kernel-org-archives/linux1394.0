Message-ID: <42BC65BE.1090104@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: sbp2 slab corruption
References: <orhdg161i0.fsf@livre.redhat.lsd.ic.unicamp.br>
In-Reply-To: <orhdg161i0.fsf@livre.redhat.lsd.ic.unicamp.br>
Content-Type: multipart/mixed;
 boundary="------------070407070604030905080302"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 24 13:00:49 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------070407070604030905080302
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Alexandre Oliva wrote on 2005-06-14:
...
> https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=158424
> 
> The problem is caused by sbp2's use of scsi_host->hostdata[0] to hold
> a scsi_id, without explicitly requesting space for it.

Could somebody apply Alexandre's patch to the Subversion repo? Thanks.
-- 
Stefan Richter
-=====-=-=-= -==- ==---
http://arcgraph.de/sr/

--------------070407070604030905080302
Content-Type: text/x-patch;
 name="firewire-scsi-host-slab-corruption.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="firewire-scsi-host-slab-corruption.patch"

--- drivers/ieee1394/sbp2.c~	2005-05-29 14:00:06.000000000 -0300
+++ drivers/ieee1394/sbp2.c	2005-05-29 20:04:07.000000000 -0300
@@ -745,7 +745,8 @@
 	list_add_tail(&scsi_id->scsi_list, &hi->scsi_ids);
 
 	/* Register our host with the SCSI stack. */
-	scsi_host = scsi_host_alloc(&scsi_driver_template, 0);
+	scsi_host = scsi_host_alloc(&scsi_driver_template,
+				    sizeof (unsigned long));
 	if (!scsi_host) {
 		SBP2_ERR("failed to register scsi host");
 		goto failed_alloc;

--------------070407070604030905080302--



