Message-ID: <45B912B4.6090901@s5r6.in-berlin.de>
Date: Thu, 25 Jan 2007 21:27:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 13/13] Fix off-by-one typo in fw_send_phy_config().
References: <20070125065217.GM2840@dinky.bitplanet.net>
In-Reply-To: <20070125065217.GM2840@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> --- a/drivers/firewire/fw-transaction.c
> +++ b/drivers/firewire/fw-transaction.c
> @@ -275,14 +275,14 @@ static void send_phy_packet(struct fw_card *card, u=
32 data, int generation)
>  }
>=20=20
>  void fw_send_phy_config(struct fw_card *card,
> -			int node_id, int generation, int gap_count)
> +			int phy_id, int generation, int gap_count)

And yet the (only?) caller of fw_send_phy_config --- fw_card_bm_work as
seen in patch 12/13 --- works with node IDs if I'm not mistaken. For
example:
	root_node_id =3D card->root_node->node_id;

When I wrote patch "firewire: consistent usage of node_id", I made it so
that fw_send_phy_config (then called fw_send_force_root) indeed took a
node ID. It extracted the phy ID which it actually wanted via the
phy_config_root_id macro. That's because I changed phy_config_root_id to
accept a node ID too, like phy_config_root_id's argument name says.
After that patch, there were *only* node IDs passed around as function
parameters or in shared structs everywhere in Juju. (Unless I missed
something.)

>  {
>  	u32 q;
>=20=20
>  	q =3D phy_identifier(PHY_PACKET_CONFIG);
> -	if (node_id > 0)
> -		q |=3D phy_config_root_id(node_id);

That would have been OK because the minimum valid value of node_id would
have been ffc0.

> -	if (gap_count > 0)

gap_count > 0 is OK too because you never want to set a zero gap count.

> +	if (phy_id >=3D 0)
> +		q |=3D phy_config_root_id(phy_id);
> +	if (gap_count >=3D 0)
>  		q |=3D phy_config_gap_count(gap_count);

Besides, it could be written more explicitly:

	if ({phy,node,whatever}_id !=3D -1)
		fill in root_ID and R;
	if (gap_count !=3D -1)
		fill in T and gap_cnt;

Or there could be actual bounds checks for {phy,node,whatever}_id and
gap_count. But that would be overkill given that fw_send_phy_config is
not likely to become an exported API.

>  	send_phy_packet(card, q, generation);
> diff --git a/drivers/firewire/fw-transaction.h b/drivers/firewire/fw-tran=
saction.h
> index 901ff53..4cc0d98 100644
> --- a/drivers/firewire/fw-transaction.h
> +++ b/drivers/firewire/fw-transaction.h
> @@ -423,7 +423,7 @@ fw_send_request(struct fw_card *card, struct fw_trans=
action *t,
>  void fw_flush_transactions(struct fw_card *card);
>=20=20
>  void fw_send_phy_config(struct fw_card *card,
> -			int node_id, int generation, int gap_count);
> +			int phy_id, int generation, int gap_count);
>=20=20
>  /* Called by the topology code to inform the device code of node
>   * activity; found, lost, or updated nodes */

Could you either drop this whole patch or send a follow-up patch which
makes fw_card_bm_work + fw_send_phy_config + phy_config_root_id consistent?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D--=3D
http://arcgraph.de/sr/



