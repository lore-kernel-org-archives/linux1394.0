Date: Mon, 18 Jun 2007 19:44:12 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH v3] firewire: optimize gap count with 1394b leaf nodes
In-Reply-To: <59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>
Message-ID: <tkrat.4005606b2fa823cd@s5r6.in-berlin.de>
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de> 
	<20070611184822.GA25812@redhat.com>
	<466DAB7E.6030504@s5r6.in-berlin.de> 
	<tkrat.d5a6632ddd0e44ee@s5r6.in-berlin.de>
	<59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Table-based gap count optimization cannot be used if 1394b repeater PHYs
are present.  But it does work with 1394b leaf nodes.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Kristian H=C3=B8gsberg <krh@redhat.com>

Updates:  Use plain int and bool instead of a bitfield, add a comment.
          Use local temp variable for topology type in build_tree().
---
 drivers/firewire/fw-card.c        |    7 +++++--
 drivers/firewire/fw-topology.c    |   16 ++++++++--------
 drivers/firewire/fw-topology.h    |    6 ------
 drivers/firewire/fw-transaction.h |    2 +-
 4 files changed, 14 insertions(+), 17 deletions(-)

Index: linux/drivers/firewire/fw-card.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-card.c
+++ linux/drivers/firewire/fw-card.c
@@ -336,8 +336,11 @@ fw_card_bm_work(struct work_struct *work
 	}
=20
  pick_me:
-	/* Now figure out what gap count to set. */
-	if (card->topology_type =3D=3D FW_TOPOLOGY_A &&
+	/*
+	 * Pick a gap count from 1394a table E-1.  The table doesn't cover
+	 * the typically much larger 1394b beta repeater delays though.
+	 */
+	if (!card->beta_repeaters_present &&
 	    card->root_node->max_hops < ARRAY_SIZE(gap_count_table))
 		gap_count =3D gap_count_table[card->root_node->max_hops];
 	else
Index: linux/drivers/firewire/fw-topology.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-topology.c
+++ linux/drivers/firewire/fw-topology.c
@@ -172,7 +172,8 @@ static struct fw_node *build_tree(struct
 	struct list_head stack, *h;
 	u32 *next_sid, *end, q;
 	int i, port_count, child_port_count, phy_id, parent_count, stack_depth;
-	int gap_count, topology_type;
+	int gap_count;
+	bool beta_repeaters_present;
=20
 	local_node =3D NULL;
 	node =3D NULL;
@@ -182,7 +183,7 @@ static struct fw_node *build_tree(struct
 	phy_id =3D 0;
 	irm_node =3D NULL;
 	gap_count =3D SELF_ID_GAP_COUNT(*sid);
-	topology_type =3D 0;
+	beta_repeaters_present =3D false;
=20
 	while (sid < end) {
 		next_sid =3D count_ports(sid, &port_count, &child_port_count);
@@ -224,11 +225,6 @@ static struct fw_node *build_tree(struct
 		if (SELF_ID_CONTENDER(q))
 			irm_node =3D node;
=20
-		if (node->phy_speed =3D=3D SCODE_BETA)
-			topology_type |=3D FW_TOPOLOGY_B;
-		else
-			topology_type |=3D FW_TOPOLOGY_A;
-
 		parent_count =3D 0;
=20
 		for (i =3D 0; i < port_count; i++) {
@@ -278,6 +274,10 @@ static struct fw_node *build_tree(struct
 		list_add_tail(&node->link, &stack);
 		stack_depth +=3D 1 - child_port_count;
=20
+		if (node->phy_speed =3D=3D SCODE_BETA &&
+		    parent_count + child_port_count > 1)
+			beta_repeaters_present =3D true;
+
 		/*
 		 * If all PHYs does not report the same gap count
 		 * setting, we fall back to 63 which will force a gap
@@ -295,7 +295,7 @@ static struct fw_node *build_tree(struct
 	card->root_node =3D node;
 	card->irm_node =3D irm_node;
 	card->gap_count =3D gap_count;
-	card->topology_type =3D topology_type;
+	card->beta_repeaters_present =3D beta_repeaters_present;
=20
 	return local_node;
 }
Index: linux/drivers/firewire/fw-topology.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-topology.h
+++ linux/drivers/firewire/fw-topology.h
@@ -20,12 +20,6 @@
 #define __fw_topology_h
=20
 enum {
-	FW_TOPOLOGY_A =3D		0x01,
-	FW_TOPOLOGY_B =3D		0x02,
-	FW_TOPOLOGY_MIXED =3D	0x03,
-};
-
-enum {
 	FW_NODE_CREATED =3D   0x00,
 	FW_NODE_UPDATED =3D   0x01,
 	FW_NODE_DESTROYED =3D 0x02,
Index: linux/drivers/firewire/fw-transaction.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-transaction.h
+++ linux/drivers/firewire/fw-transaction.h
@@ -245,7 +245,7 @@ struct fw_card {
 	struct fw_node *irm_node;
 	int color;
 	int gap_count;
-	int topology_type;
+	bool beta_repeaters_present;
=20
 	int index;
=20

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D=3D- =3D--=3D-
http://arcgraph.de/sr/




