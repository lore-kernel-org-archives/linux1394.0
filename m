From: Jim Radford <radford@indigita.com>
Subject: [PATCH] error checks to remove unneeded delays
Message-ID: <20040408181434.GA10472@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  8 11:15:14 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here are some more error checks that allow skipping subsequent delays
that are certain to timeout in the error case (usually a generation
mismatch caused by a bus reset).  This patch also adds a check for
errors when linking orbs and some nearby whitespace/trivial cleanups.

-Jim

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 1204)
+++ sbp2.c	(working copy)
@@ -361,7 +361,7 @@
 		if (schedule_timeout(HZ/10))	/* 100ms */
 			return(1);
 	}
-	return ((i > 0) ? 0:1);
+	return i <= 0;
 }
 
 /* Free's an allocated packet */
@@ -375,26 +375,24 @@
  * subaction and returns immediately. Can be used from interrupts.
  */
 int sbp2util_node_write_no_wait(struct node_entry *ne, u64 addr,
-				quadlet_t *buffer, size_t length)
+                                quadlet_t *buffer, size_t length)
 {
 	struct hpsb_packet *packet;
 
 	packet = hpsb_make_writepacket(ne->host, ne->nodeid,
-				       addr, buffer, length);
-        if (!packet)
-                return -ENOMEM;
+	                               addr, buffer, length);
+	if (!packet)
+		return -ENOMEM;
 
 	hpsb_set_packet_complete_task(packet, (void (*)(void*))sbp2_free_packet,
-				      packet);
+	                              packet);
 
 	hpsb_node_fill_packet(ne, packet);
 
-        if (hpsb_send_packet(packet) < 0) {
+	int error = hpsb_send_packet(packet);
+	if (error < 0)
 		sbp2_free_packet(packet);
-		return -EIO;
-	}
-
-	return 0;
+	return error;
 }
 
 /*
@@ -1126,7 +1124,9 @@
 	atomic_set(&scsi_id->sbp2_login_complete, 0);
 
 	SBP2_DEBUG("sbp2_query_logins: prepared to write");
-	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	int error = hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	if (error < 0)
+		return error;
 	SBP2_DEBUG("sbp2_query_logins: written");
 
 	if (sbp2util_down_timeout(&scsi_id->sbp2_login_complete, 2*HZ)) {
@@ -1250,7 +1250,9 @@
 
 	SBP2_DEBUG("sbp2_login_device: prepared to write to %08x",
 		   (unsigned int)scsi_id->sbp2_management_agent_addr);
-	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	int error = hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	if (error < 0)
+		return error;
 	SBP2_DEBUG("sbp2_login_device: written");
 
 	/*
@@ -2087,9 +2089,7 @@
 	/*
 	 * Link up the orb, and ring the doorbell if needed
 	 */
-	sbp2_link_orb_command(scsi_id, command);
-
-	return(0);
+	return sbp2_link_orb_command(scsi_id, command);
 }
 
 



