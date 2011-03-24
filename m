From: "B.J. Buchalter" <bj@mhlabs.com>
Subject: [PATCH 2/2] libraw1394: Removed commented cruft
Date: Thu, 24 Mar 2011 03:14:30 -0400
Message-Id: <A7A53A3B-DEEE-4E3C-A445-948FB4817BD9@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v1082)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Removed commented cruft=20
Changed ioctls to use local node device file as the config rom ioctls only =
work on local node device file.

Signed-off-by: Benjamin Buchalter <bj@mhlabs.com>
---
 src/fw.c |   33 ++++-----------------------------
 1 files changed, 4 insertions(+), 29 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 18aa386..4c59157 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1482,45 +1482,19 @@ fw_add_config_rom_descriptor(
 {
 	struct fw_cdev_add_descriptor request;
 	int retval;
-	/*
-		struct allocation *allocation;
-=09=09
-		allocation =3D malloc(sizeof *allocation + length);
-		if (allocation =3D=3D NULL) {
-			errno =3D ENOMEM;
-			return -1;
-		}
-=09=09
-		allocation->closure.callback =3D handle_arm_request;
-		allocation->buffer =3D initial_value;
-		allocation->tag =3D arm_tag;
-		allocation->access_rights =3D access_rights;
-		allocation->notification_options =3D notification_options;
-		allocation->client_transactions =3D client_transactions;
-		allocation->offset =3D start;
-		allocation->length =3D length;
-		if (initial_value !=3D NULL)
-			memcpy(allocation->data, initial_value, length);
-	*/
=20=09
 	request.immediate 	=3D immediate_key;
 	request.key 		=3D key;
 	request.data 		=3D ptr_to_u64(new_rom_directory);
 	request.length 		=3D size;
 	request.handle 		=3D 0;
-=09
-	retval =3D ioctl(handle->ioctl_fd, FW_CDEV_IOC_ADD_DESCRIPTOR, &request);
+	/* FW_CDEV_IOC_ADD_DESCRIPTOR must operate on the local node, so use hand=
le->local_device->fd */
+	retval =3D ioctl(handle->local_device->fd, FW_CDEV_IOC_ADD_DESCRIPTOR, &r=
equest);
 	if (retval < 0) {
-		// free(allocation);
 		return -1;
 	}
=20
 	*out_token =3D request.handle;
-	/*
-	allocation->handle =3D request.handle;
-	allocation->next =3D handle->allocations;
-	handle->allocations =3D allocation;
-	*/
 	return 0;
 }
=20
@@ -1529,7 +1503,8 @@ fw_remove_config_rom_descriptor(fw_handle_t handle, _=
_u32 token)
 {
 	struct fw_cdev_remove_descriptor request =3D {token};
=20
-	return ioctl(handle->ioctl_fd, FW_CDEV_IOC_REMOVE_DESCRIPTOR, &request);
+	/* FW_CDEV_IOC_REMOVE_DESCRIPTOR must operate on the local node, so use h=
andle->local_device->fd */
+	return ioctl(handle->local_device->fd, FW_CDEV_IOC_REMOVE_DESCRIPTOR, &re=
quest);
 }
=20
=20
--=20
1.7.2.1




