From: Yang Yanchao <yangyanchao6@huawei.com>
Subject: [PATCH] media firewire firedtv-avc fix a buffer overflow in
 avc_ca_pmt() 
Date: Mon, 7 Jun 2021 15:38:17 +0800
Message-ID: <20210607073817.1246-1-yangyanchao6@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan.carpenter@oracle.com
Cc: linux-distros@vs.openwall.org, linux-media@vger.kernel.org, linux1394-devel@lists.sourceforge.net, mchehab@kernel.org, security@kernel.org

For CVE-2021-3542:=0D
=0D
1=EF=BF=BD=EF=BF=BD=EF=BF=BDread_pos will be added four times in the patch,=
 =0D
so use "read_pos + 4 < length" and write_pos as well=0D
=0D
2. The last four bits of c->operand are used for CRC, =0D
so "sizeof (C - > operand) - 4" is used=0D
=0D
3. "read_pos+=3D2" is added after the end of read_pos, so add value (read_p=
os >=3D length)=0D
=0D
4. In order to avoid memcpy crossing the boundary, es_ info_ length > lengt=
h - read_ pos=0D
=0D
5. When the date_length is a specific input of a construction,it will cause=
 memcpy=0D
 to exceed the boundary, "(MSG - > MSG [3] & 0x7F) + date_ length) > (sizeo=
f(msg->msg) - 4)"=0D
=0D
Signed-off-by: yangyanchao <yangyanchao6@huawei.com>=0D
---=0D
 drivers/media/firewire/firedtv-avc.c | 14 +++++++++++---=0D
 drivers/media/firewire/firedtv-ci.c  |  2 ++=0D
 2 files changed, 13 insertions(+), 3 deletions(-)=0D
diff --git a/drivers/media/firewire/firedtv-avc.c b/drivers/media/firewire/=
firedtv-avc.c=0D
index 3ef5df164..8c31cf90c 100644=0D
--- a/drivers/media/firewire/firedtv-avc.c=0D
+++ b/drivers/media/firewire/firedtv-avc.c=0D
@@ -1169,7 +1169,11 @@ int avc_ca_pmt(struct firedtv *fdtv, char *msg, int =
length)=0D
 		read_pos +=3D program_info_length;=0D
 		write_pos +=3D program_info_length;=0D
 	}=0D
-	while (read_pos < length) {=0D
+	while (read_pos + 4 < length) {=0D
+		if (write_pos + 4 >=3D sizeof(c->operand) - 4) {=0D
+			ret =3D -EINVAL;=0D
+			goto out;=0D
+		}=0D
 		c->operand[write_pos++] =3D msg[read_pos++];=0D
 		c->operand[write_pos++] =3D msg[read_pos++];=0D
 		c->operand[write_pos++] =3D msg[read_pos++];=0D
@@ -1181,13 +1185,17 @@ int avc_ca_pmt(struct firedtv *fdtv, char *msg, int=
 length)=0D
 		c->operand[write_pos++] =3D es_info_length >> 8;=0D
 		c->operand[write_pos++] =3D es_info_length & 0xff;=0D
 		if (es_info_length > 0) {=0D
+			if (read_pos >=3D length) {=0D
+				ret =3D -EINVAL;=0D
+				goto out;=0D
+			}=0D
 			pmt_cmd_id =3D msg[read_pos++];=0D
 			if (pmt_cmd_id !=3D 1 && pmt_cmd_id !=3D 4)=0D
 				dev_err(fdtv->device, "invalid pmt_cmd_id %d at stream level\n",=0D
 					pmt_cmd_id);=0D
 =0D
-			if (es_info_length > sizeof(c->operand) - 4 -=0D
-					     write_pos) {=0D
+			if (es_info_length > sizeof(c->operand) - 4 - write_pos ||=0D
+			    es_info_length > length - read_pos) {=0D
 				ret =3D -EINVAL;=0D
 				goto out;=0D
 			}=0D
diff --git a/drivers/media/firewire/firedtv-ci.c b/drivers/media/firewire/f=
iredtv-ci.c=0D
index 8dc5a7495..0e7ffa156 100644=0D
--- a/drivers/media/firewire/firedtv-ci.c=0D
+++ b/drivers/media/firewire/firedtv-ci.c=0D
@@ -135,6 +135,8 @@ static int fdtv_ca_pmt(struct firedtv *fdtv, void *arg)=
=0D
 		data_length =3D 0;=0D
 		for (i =3D 0; i < (msg->msg[3] & 0x7f); i++)=0D
 			data_length =3D (data_length << 8) + msg->msg[data_pos++];=0D
+		if (((msg->msg[3] & 0x7f) + date_length) > (sizeof(msg->msg) - 4))=0D
+			return -EINVAL;=0D
 	} else {=0D
 		data_length =3D msg->msg[3];=0D
 	}=0D
-- =0D
2.23.0


