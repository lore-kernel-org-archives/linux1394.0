Date: Sat, 27 Jan 2007 16:59:15 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/10] Implement gap count optimization.
In-Reply-To: <20070126053750.GB3651@dinky.bitplanet.net>
Message-ID: <tkrat.fd2b31f0a8ce9fdc@s5r6.in-berlin.de>
References: <20070126053750.GB3651@dinky.bitplanet.net>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 26 Jan, Kristian H=F8gsberg wrote:
> @@ -286,7 +342,8 @@ report_found_node(struct fw_card *card,
>  	int b_path =3D (node->phy_speed =3D=3D SCODE_BETA);
>=20=20
>  	if (parent !=3D NULL) {
> -		node->max_speed =3D min(parent->max_speed, node->phy_speed);
> +		node->max_speed =3D min((u8)parent->max_speed,
> +				      (u8)node->phy_speed);
>  		node->b_path =3D parent->b_path && b_path;
>  	} else {
>  		node->max_speed =3D node->phy_speed;


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: fix compilation with gcc 3.4

drivers/firewire/fw-topology.c: In function `report_found_node':
drivers/firewire/fw-topology.c:345: error: `typeof' applied to a bit-field
drivers/firewire/fw-topology.c:345: error: `typeof' applied to a bit-field

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
gcc 4.1.1 (Gentoo 4.1.1-r3) is fine with this.
gcc 3.4.1 (Mandrakelinux 10.1 3.4.1-4mdk) doesn't like it.

Index: linux-2.6.20-rc6/drivers/firewire/fw-topology.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux-2.6.20-rc6.orig/drivers/firewire/fw-topology.c	2007-01-27 16:29:1=
1.000000000 +0100
+++ linux-2.6.20-rc6/drivers/firewire/fw-topology.c	2007-01-27 16:41:37.000=
000000 +0100
@@ -342,8 +342,9 @@ report_found_node(struct fw_card *card,
 	int b_path =3D (node->phy_speed =3D=3D SCODE_BETA);
=20
 	if (parent !=3D NULL) {
-		node->max_speed =3D min((u8)parent->max_speed,
-				      (u8)node->phy_speed);
+		/* min() macro doesn't work here with gcc 3.4 */
+		node->max_speed =3D parent->max_speed < node->phy_speed ?
+					parent->max_speed : node->phy_speed;
 		node->b_path =3D parent->b_path && b_path;
 	} else {
 		node->max_speed =3D node->phy_speed;


--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D-=3D=3D
http://arcgraph.de/sr/




