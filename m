Subject: Re: SVN upgraded to 0.23
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030519133729.GX7136@phunnypharm.org>
References: <20030519133729.GX7136@phunnypharm.org>
Content-Type: multipart/mixed; boundary="=-rJFA++eUPixZiYDyYWKR"
Message-Id: <1053378423.2091.4.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 14:09:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--=-rJFA++eUPixZiYDyYWKR
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, 2003-05-19 at 09:37, Ben Collins wrote:
> It will require anyone using anon or authenticated access to upgrade
> aswell. Sorry about the inconvenience.
> 
> Also, 0.23 will require you to change your URL to this:
> 
> 	svn+ssh://...
> 
> You wont have to edit ~/.subversion/* files anymore, but you will still
> need the ~/.ssh/config entry for the username to be set correctly (if it
> isn't the same as your current login).
> 
> I'll have updated static clients available soon.

Ben, I've downloaded the new client you created today. I need to apply a
patch to fix SBP-2 LUN directories (as opposed to unit directory LUN
keys). When I try 
svn co svn+ssh://svn.linux1394.org/ieee1394/
I receive the error "Couldn't find the repository."

I have attached my patch for you to review and to try to apply to trunk
as well. (The chunk that touches csr.c is to make updates to 2.4 kernels
with the preempt patch compile successfully.)

+-DRD-+




--=-rJFA++eUPixZiYDyYWKR
Content-Disposition: attachment; filename=sbp2-lun-directory.patch
Content-Type: text/x-patch; name=sbp2-lun-directory.patch; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 7bit

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 931)
+++ nodemgr.c	(working copy)
@@ -611,6 +611,8 @@
 			break;
 
 		case CONFIG_ROM_LOGICAL_UNIT_DIRECTORY:
+			
+			ud->flags |= UNIT_DIRECTORY_LUN_DIRECTORY;
 			ud_temp = nodemgr_process_unit_directory(ne, address + value * 4, ud);
 
 			/* inherit unspecified values */
Index: nodemgr.h
===================================================================
--- nodemgr.h	(revision 931)
+++ nodemgr.h	(working copy)
@@ -86,6 +86,7 @@
 #define UNIT_DIRECTORY_VERSION		0x08
 #define UNIT_DIRECTORY_VENDOR_TEXT	0x10
 #define UNIT_DIRECTORY_MODEL_TEXT	0x20
+#define UNIT_DIRECTORY_LUN_DIRECTORY	0x40
 
 /*
  * A unit directory corresponds to a protocol supported by the
Index: sbp2.c
===================================================================
--- sbp2.c	(revision 931)
+++ sbp2.c	(working copy)
@@ -635,6 +635,10 @@
 	struct sbp2scsi_host_info *hi;
 
 	SBP2_DEBUG("sbp2_probe");
+	
+	if (ud->flags & UNIT_DIRECTORY_LUN_DIRECTORY)
+		return -1;
+	
 	hi = sbp2_add_host(ud->ne->host);
 
 	if (!hi)
@@ -1662,31 +1666,40 @@
 		}
 	}
 
-	/* If our list is empty, add a base scsi_id (happens in a normal
-	 * case where there is no logical_unit_number entry */
-	if (list_empty(&scsi_group->scsi_id_list)) {
-		scsi_id = kmalloc(sizeof(*scsi_id), GFP_KERNEL);
-		if (!scsi_id) {
-			SBP2_ERR("Out of memory adding scsi_id");
-			return;
+	/* if this is a logical unit directory entry (has a parent normal unit directory),
+		process the parent to get the common values (they do not normally exist 
+		within the logical unit directory).
+	*/
+	if (ud->parent) {
+		sbp2_parse_unit_directory(scsi_group, ud->parent);
+	} else {
+	
+		/* If our list is empty, add a base scsi_id (happens in a normal
+		 * case where there is no logical_unit_number entry */
+		if (list_empty(&scsi_group->scsi_id_list)) {
+			scsi_id = kmalloc(sizeof(*scsi_id), GFP_KERNEL);
+			if (!scsi_id) {
+				SBP2_ERR("Out of memory adding scsi_id");
+				return;
+			}
+			memset(scsi_id, 0, sizeof(*scsi_id));
+	
+			scsi_id->sbp2_device_type_and_lun = SBP2_DEVICE_TYPE_LUN_UNINITIALIZED;
+			list_add_tail(&scsi_id->list, &scsi_group->scsi_id_list);
 		}
-		memset(scsi_id, 0, sizeof(*scsi_id));
 
-		scsi_id->sbp2_device_type_and_lun = SBP2_DEVICE_TYPE_LUN_UNINITIALIZED;
-		list_add_tail(&scsi_id->list, &scsi_group->scsi_id_list);
+		/* Update the generic fields in all the LUN's */
+		list_for_each (lh, &scsi_group->scsi_id_list) {
+			scsi_id = list_entry(lh, struct scsi_id_instance_data, list);
+	
+			scsi_id->sbp2_management_agent_addr = management_agent_addr;
+			scsi_id->sbp2_command_set_spec_id = command_set_spec_id;
+			scsi_id->sbp2_command_set = command_set;
+			scsi_id->sbp2_unit_characteristics = unit_characteristics;
+			scsi_id->sbp2_firmware_revision = firmware_revision;
+			scsi_id->workarounds = workarounds;
+		}
 	}
-
-	/* Update the generic fields in all the LUN's */
-	list_for_each (lh, &scsi_group->scsi_id_list) {
-		scsi_id = list_entry(lh, struct scsi_id_instance_data, list);
-
-		scsi_id->sbp2_management_agent_addr = management_agent_addr;
-		scsi_id->sbp2_command_set_spec_id = command_set_spec_id;
-		scsi_id->sbp2_command_set = command_set;
-		scsi_id->sbp2_unit_characteristics = unit_characteristics;
-		scsi_id->sbp2_firmware_revision = firmware_revision;
-		scsi_id->workarounds = workarounds;
-	}
 }
 
 /*
Index: csr.c
===================================================================
--- csr.c	(revision 931)
+++ csr.c	(working copy)
@@ -19,6 +19,7 @@
 
 #include <linux/string.h>
 #include <linux/module.h> /* needed for MODULE_PARM */
+#include <linux/sched.h>
 
 #include "ieee1394_types.h"
 #include "hosts.h"

--=-rJFA++eUPixZiYDyYWKR--




