Mime-Version: 1.0 (Apple Message framework v1082)
Subject: [PATCH 1/2] libraw1394: Added initial implementation of code to
	support juju ABI to add and remove config ROM directories
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <A1C83000-AF26-4AF1-9092-4652C18B8FCE@mhlabs.com>
Date: Thu, 24 Mar 2011 03:14:27 -0400
Message-Id: <06A77578-4A2F-4D9C-8E41-6D4664B4A11A@mhlabs.com>
References: <A1C83000-AF26-4AF1-9092-4652C18B8FCE@mhlabs.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This adds initial implementation of code to support juju ABI to add and rem=
ove config ROM directories; part 2 fixes a problem with the fd used and rem=
oves some commented code.

Signed-off-by: Benjamin Buchalter <bj@mhlabs.com>
---
 src/dispatch.c |   38 ++++++++++++++++++++++++++++++++++
 src/fw.c       |   62 ++++++++++++++++++++++++++++++++++++++++++++++++++++=
++++
 src/fw.h       |   12 ++++++++++
 src/raw1394.h  |   14 +++++++++++-
 4 files changed, 125 insertions(+), 1 deletions(-)

diff --git a/src/dispatch.c b/src/dispatch.c
index 72a45a4..e0b46e0 100644
--- a/src/dispatch.c
+++ b/src/dispatch.c
@@ -519,6 +519,44 @@ int raw1394_update_config_rom(raw1394handle_t handle, =
const quadlet_t
 			new_rom, size, rom_version);
 }
=20
+int raw1394_add_config_rom_descriptor(
+		raw1394handle_t handle,=20
+		const quadlet_t	immediate_key,=20
+		const quadlet_t	key,=20
+		const quadlet_t *new_rom_directory,=20
+		size_t size,
+		__u32 *out_token
+		)
+{
+	if (!handle) {
+		errno =3D EINVAL;
+		return -1;
+	}
+	if (handle->is_fw)
+		return fw_add_config_rom_descriptor(handle->mode.fw, immediate_key, key,=
 new_rom_directory, size, out_token);
+	else {
+		errno =3D EINVAL;
+		return -1;
+	}=09
+}
+
+
+int raw1394_remove_config_rom_descriptor(
+		raw1394handle_t handle,=20
+		__u32 token)
+{
+	if (!handle) {
+		errno =3D EINVAL;
+		return -1;
+	}
+	if (handle->is_fw)
+		return fw_remove_config_rom_descriptor(handle->mode.fw, token);
+	else {
+		errno =3D EINVAL;
+		return -1;
+	}
+}
+
 int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
         size_t buffersize, size_t *rom_size, unsigned char *rom_version)
 {
diff --git a/src/fw.c b/src/fw.c
index baa3e93..18aa386 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1472,6 +1472,68 @@ fw_update_config_rom(fw_handle_t handle, const quadl=
et_t *new_rom,
 }
=20
 int
+fw_add_config_rom_descriptor(
+	fw_handle_t handle,=20
+	const quadlet_t	immediate_key,=20
+	const quadlet_t	key,=20
+	const quadlet_t *new_rom_directory,=20
+	size_t size,
+	__u32 *out_token)
+{
+	struct fw_cdev_add_descriptor request;
+	int retval;
+	/*
+		struct allocation *allocation;
+=09=09
+		allocation =3D malloc(sizeof *allocation + length);
+		if (allocation =3D=3D NULL) {
+			errno =3D ENOMEM;
+			return -1;
+		}
+=09=09
+		allocation->closure.callback =3D handle_arm_request;
+		allocation->buffer =3D initial_value;
+		allocation->tag =3D arm_tag;
+		allocation->access_rights =3D access_rights;
+		allocation->notification_options =3D notification_options;
+		allocation->client_transactions =3D client_transactions;
+		allocation->offset =3D start;
+		allocation->length =3D length;
+		if (initial_value !=3D NULL)
+			memcpy(allocation->data, initial_value, length);
+	*/
+=09
+	request.immediate 	=3D immediate_key;
+	request.key 		=3D key;
+	request.data 		=3D ptr_to_u64(new_rom_directory);
+	request.length 		=3D size;
+	request.handle 		=3D 0;
+=09
+	retval =3D ioctl(handle->ioctl_fd, FW_CDEV_IOC_ADD_DESCRIPTOR, &request);
+	if (retval < 0) {
+		// free(allocation);
+		return -1;
+	}
+
+	*out_token =3D request.handle;
+	/*
+	allocation->handle =3D request.handle;
+	allocation->next =3D handle->allocations;
+	handle->allocations =3D allocation;
+	*/
+	return 0;
+}
+
+int
+fw_remove_config_rom_descriptor(fw_handle_t handle, __u32 token)
+{
+	struct fw_cdev_remove_descriptor request =3D {token};
+
+	return ioctl(handle->ioctl_fd, FW_CDEV_IOC_REMOVE_DESCRIPTOR, &request);
+}
+
+
+int
 fw_get_config_rom(fw_handle_t handle, quadlet_t *buffer,
 		       size_t buffersize, size_t *rom_size,
 		       unsigned char *rom_version)
diff --git a/src/fw.h b/src/fw.h
index b17d857..4b2cf8a 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -200,6 +200,18 @@ int fw_start_fcp_listen(fw_handle_t handle);
 int fw_stop_fcp_listen(fw_handle_t handle);
 int fw_update_config_rom(fw_handle_t handle, const quadlet_t *new_rom,
 		   size_t size, unsigned char rom_version);
+=09=09=20=20=20
+int fw_add_config_rom_descriptor(
+	fw_handle_t handle,=20
+	const quadlet_t	immediate_key,=20
+	const quadlet_t	key,=20
+	const quadlet_t *new_rom_directory,=20
+	size_t size,
+	__u32 *out_token);
+=09
+int fw_remove_config_rom_descriptor(fw_handle_t handle, __u32 token);
+=09
+=09=09=20=20=20
 int fw_get_config_rom(fw_handle_t handle, quadlet_t *buffer,
 		   size_t buffersize, size_t *rom_size,
 		   unsigned char *rom_version);
diff --git a/src/raw1394.h b/src/raw1394.h
index 762276f..2ac4775 100644
--- a/src/raw1394.h
+++ b/src/raw1394.h
@@ -1164,7 +1164,19 @@ const char *raw1394_get_libversion(void);
=20
 int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
         *new_rom, size_t size, unsigned char rom_version);
-
+=20=20=20=20=20=20=20=20
+int raw1394_add_config_rom_descriptor(
+		raw1394handle_t handle,=20
+		const quadlet_t	immediate_key,=20
+		const quadlet_t	key,=20
+		const quadlet_t *new_rom_directory,=20
+		size_t size,
+		u_int32_t *out_token
+		);
+
+int raw1394_remove_config_rom_descriptor(
+		raw1394handle_t handle,=20
+		u_int32_t token);
=20
 /**
  * raw1394_get_config_rom - reads the current version of the configuration=
 ROM of a host
--=20
1.7.2.1




