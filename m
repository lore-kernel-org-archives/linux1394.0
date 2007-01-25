Message-ID: <45B93961.4090700@s5r6.in-berlin.de>
Date: Fri, 26 Jan 2007 00:12:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 12/13] Make sure we always set the root hold-off but when
	we issue a bus reset.
References: <20070125065154.GL2840@dinky.bitplanet.net>
In-Reply-To: <20070125065154.GL2840@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> @@ -220,7 +220,7 @@ fw_card_bm_work(struct work_struct *work)
>  	struct fw_device *root;
>  	struct bm_data bmd;
>  	unsigned long flags;
> -	int new_root_id, irm_id, gap_count, generation, grace;
> +	int root_node_id, new_root_id, irm_id, gap_count, generation, grace;
...
> @@ -328,11 +329,11 @@ fw_card_bm_work(struct work_struct *work)
>  		gap_count =3D -1;
>=20=20
>  	if (card->bm_retries++ > 5)
> -		new_root_id =3D -1;
> +		new_root_id =3D root_node_id;
...

drivers/firewire/fw-card.c:223: warning: 'root_node_id' may be used
uninitialized in this function

Gcc is obviously inspired by "goto pick_me". Perhaps initialize it to -1?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D-=3D-
http://arcgraph.de/sr/



