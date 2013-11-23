From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 02/17] firewire-lib: Add macros instead of fixed value for
	AMDTP
Date: Sat, 23 Nov 2013 15:07:49 +0900
Message-Id: <1385186884-8259-3-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: clemens@ladisch.de, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

This patch adds some macros instead of fixed value for AMDTP in IEC 61883-6.
These macros will also be used by followed patches.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 sound/firewire/amdtp.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/sound/firewire/amdtp.c b/sound/firewire/amdtp.c
index c9b45a0..fbd24db 100644
--- a/sound/firewire/amdtp.c
+++ b/sound/firewire/amdtp.c
@@ -20,12 +20,28 @@
=20
 #define TRANSFER_DELAY_TICKS	0x2e00 /* 479.17 =C2=B5s */
=20
+/* isochronous header parameters */
+#define ISO_DATA_LENGTH_SHIFT	16
 #define TAG_CIP			1
=20
+/* common isochronous packet header parameters */
 #define CIP_EOH			(1u << 31)
+#define CIP_EOH_MASK		0x80000000
 #define CIP_FMT_AM		(0x10 << 24)
-#define AMDTP_FDF_AM824		(0 << 19)
-#define AMDTP_FDF_SFC_SHIFT	16
+#define CIP_FMT_MASK		0x3f000000
+#define CIP_SYT_MASK		0x0000ffff
+#define CIP_SYT_NO_INFO		0xffff
+#define CIP_FDF_MASK		0x00ff0000
+#define CIP_FDF_SFC_SHIFT	16
+
+/*
+ * Audio and Music transfer protocol specific parameters
+ * only "Clock-based rate controll mode" is supported
+ */
+#define AMDTP_FDF_AM824		(0 << (CIP_FDF_SFC_SHIFT + 3))
+#define AMDTP_DBS_MASK		0x00ff0000
+#define AMDTP_DBS_SHIFT		16
+#define AMDTP_DBC_MASK		0x000000ff
=20
 /* TODO: make these configurable */
 #define INTERRUPT_INTERVAL	16
@@ -280,9 +296,9 @@ static unsigned int calculate_syt(struct amdtp_stream *=
s,
 		syt =3D (cycle + syt_offset / TICKS_PER_CYCLE) << 12;
 		syt +=3D syt_offset % TICKS_PER_CYCLE;
=20
-		return syt & 0xffff;
+		return syt & CIP_SYT_MASK;
 	} else {
-		return 0xffff; /* no info */
+		return CIP_SYT_NO_INFO; /* no info */
 	}
 }
=20
@@ -438,17 +454,17 @@ static void queue_out_packet(struct amdtp_stream *s, =
unsigned int cycle)
 	syt =3D calculate_syt(s, cycle);
 	if (!(s->flags & CIP_BLOCKING))
 		data_blocks =3D calculate_data_blocks(s);
-	else if (syt !=3D 0xffff)
+	else if (syt !=3D CIP_SYT_NO_INFO)
 		data_blocks =3D s->syt_interval;
 	else
 		data_blocks =3D 0;
=20
 	buffer =3D s->buffer.packets[index].buffer;
 	buffer[0] =3D cpu_to_be32(ACCESS_ONCE(s->source_node_id_field) |
-				(s->data_block_quadlets << 16) |
+				(s->data_block_quadlets << AMDTP_DBS_SHIFT) |
 				s->data_block_counter);
 	buffer[1] =3D cpu_to_be32(CIP_EOH | CIP_FMT_AM | AMDTP_FDF_AM824 |
-				(s->sfc << AMDTP_FDF_SFC_SHIFT) | syt);
+				(s->sfc << CIP_FDF_SFC_SHIFT) | syt);
 	buffer +=3D 2;
=20
 	pcm =3D ACCESS_ONCE(s->pcm);
--=20
1.8.3.2




