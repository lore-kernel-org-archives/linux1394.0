Subject: send_phy_packet
From: =?iso-8859-1?Q?Sebastian_Sch=FCppel?=
	<sebastian.schueppel@etit.tu-chemnitz.de>
Message-Id: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
Date: Wed, 9 Jun 2010 13:46:15 +0200
Mime-Version: 1.0 (Apple Message framework v1078)
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi everybody,

we currently working on a project were we need to send phy packet so I went=
 ahead and tried my best, since this is the first submit to a linux kernel =
module. Here is the code (comments are welcome):=20


Signed-off-by: Sebastian Sch=FCppel <sebastian.schueppel@etit.tu-chemnitz.de>
---
 drivers/firewire/core-cdev.c        |   15 +++++++++++++++
 drivers/firewire/core-transaction.c |   22 +++++++++++++++++++++-
 drivers/firewire/core.h             |    1 +
 include/linux/firewire-cdev.h       |   10 ++++++++++
 4 files changed, 47 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 9d1a1a1..85abedb 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -385,6 +385,7 @@ union ioctl_arg {
 	struct fw_cdev_allocate_iso_resource	allocate_iso_resource;
 	struct fw_cdev_send_stream_packet	send_stream_packet;
 	struct fw_cdev_get_cycle_timer2		get_cycle_timer2;
+        struct fw_cdev_send_phy_packet          send_phy_packet;
 };
=20
 static int ioctl_get_info(struct client *client, union ioctl_arg *arg)
@@ -1322,6 +1323,16 @@ static int ioctl_send_stream_packet(struct client *c=
lient, union ioctl_arg *arg)
 	return init_request(client, &request, dest, a->speed);
 }
=20
+
+static int ioctl_send_phy_packet(struct client* client, union ioctl_arg* a=
rg)=20
+{
+  struct fw_cdev_send_phy_packet *a =3D &arg->send_phy_packet;
+=20=20
+  fw_send_phy_packet(client->device->card,a->data,a->generation);
+
+  return 0;
+}
+
 static int (* const ioctl_handlers[])(struct client *, union ioctl_arg *) =
=3D {
 	ioctl_get_info,
 	ioctl_send_request,
@@ -1344,6 +1355,7 @@ static int (* const ioctl_handlers[])(struct client *=
, union ioctl_arg *) =3D {
 	ioctl_send_broadcast_request,
 	ioctl_send_stream_packet,
 	ioctl_get_cycle_timer2,
+	ioctl_send_phy_packet,
 };
=20
 static int dispatch_ioctl(struct client *client,
@@ -1506,3 +1518,6 @@ const struct file_operations fw_device_ops =3D {
 	.compat_ioctl	=3D fw_device_op_compat_ioctl,
 #endif
 };
+
+
+
diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-tr=
ansaction.c
index fdc33ff..4159093 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -434,6 +434,26 @@ void fw_send_phy_config(struct fw_card *card,
 	mutex_unlock(&phy_config_mutex);
 }
=20
+void fw_send_phy_packet(struct fw_card *card, u32 data, int generation)
+{
+	long timeout =3D DIV_ROUND_UP(HZ, 10);
+	/* u32 data =3D PHY_IDENTIFIER(PHY_PACKET_CONFIG) | */
+	/* 	   PHY_CONFIG_ROOT_ID(node_id) | */
+	/* 	   PHY_CONFIG_GAP_COUNT(gap_count); */
+
+	mutex_lock(&phy_config_mutex);
+
+	phy_config_packet.header[0] =3D data;
+	phy_config_packet.header[1] =3D ~data;
+	phy_config_packet.generation =3D generation;
+	INIT_COMPLETION(phy_config_done);
+
+	card->driver->send_request(card, &phy_config_packet);
+	wait_for_completion_timeout(&phy_config_done, timeout);
+
+	mutex_unlock(&phy_config_mutex);
+}
+
 static struct fw_address_handler *lookup_overlapping_address_handler(
 	struct list_head *list, unsigned long long offset, size_t length)
 {
@@ -994,7 +1014,7 @@ static struct fw_address_handler registers =3D {
 	.address_callback	=3D handle_registers,
 };
=20
-MODULE_AUTHOR("Kristian Hoegsberg <krh@bitplanet.net>");
+MODULE_AUTHOR("Kristian Hoegsberg_test <krh@bitplanet.net>");
 MODULE_DESCRIPTION("Core IEEE1394 transaction logic");
 MODULE_LICENSE("GPL");
=20
diff --git a/drivers/firewire/core.h b/drivers/firewire/core.h
index 0ecfcd9..e69a22f 100644
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -222,5 +222,6 @@ void fw_fill_response(struct fw_packet *response, u32 *=
request_header,
 		      int rcode, void *payload, size_t length);
 void fw_send_phy_config(struct fw_card *card,
 			int node_id, int generation, int gap_count);
+void fw_send_phy_packet(struct fw_card *card, u32 data, int generation);
=20
 #endif /* _FIREWIRE_CORE_H */
diff --git a/include/linux/firewire-cdev.h b/include/linux/firewire-cdev.h
index 6ffb24a..2faa323 100644
--- a/include/linux/firewire-cdev.h
+++ b/include/linux/firewire-cdev.h
@@ -251,6 +251,8 @@ union fw_cdev_event {
 /* available since kernel version 2.6.34 */
 #define FW_CDEV_IOC_GET_CYCLE_TIMER2   _IOWR('#', 0x14, struct fw_cdev_get=
_cycle_timer2)
=20
+#define FW_CDEV_IOC_SEND_PHY_PACKET _IOW('#', 0x15, struct fw_cdev_send_ph=
y_packet)
+
 /*
  * FW_CDEV_VERSION History
  *  1  (2.6.22)  - initial version
@@ -693,4 +695,12 @@ struct fw_cdev_send_stream_packet {
 	__u32 speed;
 };
=20
+
+
+struct fw_cdev_send_phy_packet {
+  __u32 data;
+  __u32 generation;
+};
+
+
 #endif /* _LINUX_FIREWIRE_CDEV_H */

--------------------------------------------------------------------------
//// i forgot to take out a debug thing to check if it is my modified code.
--------------------------------------------------------------------------

Signed-off-by: Sebastian Sch=FCppel <sebastian.schueppel@etit.tu-chemnitz.de>
---
 drivers/firewire/core-transaction.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-tr=
ansaction.c
index 4159093..cde701e 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -1014,7 +1014,7 @@ static struct fw_address_handler registers =3D {
 	.address_callback	=3D handle_registers,
 };
=20
-MODULE_AUTHOR("Kristian Hoegsberg_test <krh@bitplanet.net>");
+MODULE_AUTHOR("Kristian Hoegsberg <krh@bitplanet.net>");
 MODULE_DESCRIPTION("Core IEEE1394 transaction logic");
 MODULE_LICENSE("GPL");
=20
--=20
1.7.0.4







