From: Manish Singh <manish.singh@oracle.com>
Subject: Trivial patch: sbp2.c
Message-ID: <20030717020425.GA22718@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="X1bOJ3K7DJ5YkBrT"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 19:05:16 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--X1bOJ3K7DJ5YkBrT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following corrects a silly typo in my previous query logins patch. This
only trips when CONFIG_IEEE1394_SBP2_PACKET_DUMP is on. Patch is against
the trunk, and applies fine to the linux-2.4 branch as well.

-Manish

--X1bOJ3K7DJ5YkBrT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2-query-logins-typo.patch"

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 1001)
+++ sbp2.c	(working copy)
@@ -1147,7 +1147,7 @@
 
 	SBP2_DEBUG("sbp2_query_logins: orb byte-swapped");
 
-	sbp2util_packet_dump(scsi_id->query_logins_orb, sizeof(stuct sbp2_query_logins_orb),
+	sbp2util_packet_dump(scsi_id->query_logins_orb, sizeof(struct sbp2_query_logins_orb),
 			     "sbp2 query logins orb", scsi_id->query_logins_orb_dma);
 
 	memset(scsi_id->query_logins_response, 0, sizeof(struct sbp2_query_logins_response));

--X1bOJ3K7DJ5YkBrT--



