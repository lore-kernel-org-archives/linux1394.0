From: "Whiting, Mark" <mark.whiting@guidancesoftware.com>
Subject: [PATCH 2/3] firewire: Fixed SBP2 driver when PAGE_SIZE > 32K.
Date: Fri, 29 May 2015 15:20:03 +0000
Message-ID: <FBBFE249EB65AE4DA87AB1530882E21869D4B5DC@pasmbx02c.guidancesoftware.com>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Inside a command ORB the length fields in the ORB and the page tables are 1=
6-bit
fields.  When PAGE_SIZE is larger than 32K sbp2_map_scatterlist fails becau=
se
the size of the page is truncated to fit in the 16-bit length field resulti=
ng in
a length of 0. Logic was added to split each page into multiple table entri=
es in
order to not overflow the length field.
---
 drivers/firewire/sbp2.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index c22606f..d61612d 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -1399,7 +1399,7 @@ static int sbp2_map_scatterlist(struct sbp2_command_o=
rb *orb,
 		struct fw_device *device, struct sbp2_logical_unit *lu)
 {
 	struct scatterlist *sg =3D scsi_sglist(orb->cmd);
-	int i, n;
+	int i, n, idx;
=20
 	n =3D scsi_dma_map(orb->cmd);
 	if (n <=3D 0)
@@ -1412,7 +1412,7 @@ static int sbp2_map_scatterlist(struct sbp2_command_o=
rb *orb,
 	 * as the second generation iPod which doesn't support page
 	 * tables.
 	 */
-	if (n =3D=3D 1) {
+	if ((n =3D=3D 1) && (sg_dma_len(sg) <=3D SBP2_MAX_SEG_SIZE)) {
 		orb->request.data_descriptor.high =3D
 			cpu_to_be32(lu->tgt->address_high);
 		orb->request.data_descriptor.low  =3D
@@ -1422,9 +1422,20 @@ static int sbp2_map_scatterlist(struct sbp2_command_=
orb *orb,
 		return 0;
 	}
=20
+	idx =3D 0;
 	for_each_sg(sg, sg, n, i) {
-		orb->page_table[i].high =3D cpu_to_be32(sg_dma_len(sg) << 16);
-		orb->page_table[i].low =3D cpu_to_be32(sg_dma_address(sg));
+		u32 length_remaining =3D sg_dma_len(sg);
+		u32 dma_addr =3D sg_dma_address(sg);
+		while (length_remaining) {
+			u32 bytes_this_time =3D
+				min(length_remaining, (u32)SBP2_MAX_SEG_SIZE);
+			orb->page_table[idx].high =3D
+				cpu_to_be32(bytes_this_time << 16);
+			orb->page_table[idx].low =3D cpu_to_be32(dma_addr);
+			length_remaining -=3D bytes_this_time;
+			dma_addr +=3D bytes_this_time;
+			idx++;
+		}
 	}
=20
 	orb->page_table_bus =3D
@@ -1443,7 +1454,7 @@ static int sbp2_map_scatterlist(struct sbp2_command_o=
rb *orb,
 	orb->request.data_descriptor.high =3D cpu_to_be32(lu->tgt->address_high);
 	orb->request.data_descriptor.low  =3D cpu_to_be32(orb->page_table_bus);
 	orb->request.misc |=3D cpu_to_be32(COMMAND_ORB_PAGE_TABLE_PRESENT |
-					 COMMAND_ORB_DATA_SIZE(n));
+					 COMMAND_ORB_DATA_SIZE(idx));
=20
 	return 0;
=20
--=20
1.9.0



