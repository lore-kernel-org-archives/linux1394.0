Sender: Tim Jordan <tim@insipid.org.uk>
Subject: Re: [RFT PATCH] firewire: core: resume remote ports when starting a
	host, fix DCT6200 recognition
Mime-Version: 1.0 (Apple Message framework v1244.3)
Content-Type: multipart/signed;
	boundary="Apple-Mail=_7E55B1C3-7BF4-4F7F-BF16-A2AC7191F214";
	protocol="application/pkcs7-signature"; micalg=sha1
From: Tim Jordan <tim@insipid.ca>
In-Reply-To: <20110806193046.2d36b3ea@stein>
Date: Sun, 7 Aug 2011 10:11:31 -0700
Message-Id: <5450A3D1-DE8B-4E50-BD0C-621A5978E72B@insipid.ca>
References: <3AC502596698B940A471FFE6ACC02A4B7CD296A27E@MAIL.cheyne.local>
	<4DD4D2C8.6020401@ladisch.de> <20110519161939.13bc428f@stein>
	<9F631713-1794-444E-9AF5-8BC9835BF81F@insipid.org.uk>
	<20110519215154.7fb7fbbc@stein>
	<977B7F29-744D-4461-A85C-C396C3303837@insipid.org.uk>
	<20110520143528.35d20800@stein>
	<BE48F7F374764A5490F726831094FFE9@workpc>
	<20110528173219.53ab7d8c@stein>
	<595445BD-6A6D-4FDF-A57B-0C238FE7D44D@insipid.org.uk>
	<20110806193046.2d36b3ea@stein>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Tim Jordan <tim@insipid.org.uk>

--Apple-Mail=_7E55B1C3-7BF4-4F7F-BF16-A2AC7191F214
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Since kernel 3.0.0 I haven't noticed the problem, I will try and recreate i=
t and let you know

Regards

Tim
On Aug 6, 2011, at 10:30 AM, Stefan Richter wrote:

> After initializing an IEEE 1394 host, broadcast a resume packet.  This ma=
kes
> remote nodes visible which suspended their ports while the host was down.
>=20
> Motorola DCT6200 cable receiver was affected, perhaps other devices too.
> http://marc.info/?t=3D113202715800001
> http://marc.info/?t=3D130576061800004
>=20
> This is a forward-port from the former ieee1394 driver.
> http://git.kernel.org/linus/48622b7bde008387218a416586e9d072b385f1ae
>=20
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> Tim, could you apply this and see whether it works like I hope it does?
>=20
> drivers/firewire/core-card.c        |    9 +++++++
> drivers/firewire/core-transaction.c |   36 +++++++++++++++++++---------
> drivers/firewire/core.h             |    1 +
> include/linux/firewire.h            |    1 +
> 4 files changed, 36 insertions(+), 11 deletions(-)
>=20
> Index: b/drivers/firewire/core-card.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/core-card.c
> +++ b/drivers/firewire/core-card.c
> @@ -502,6 +502,15 @@ static void bm_work(struct work_struct *
> 	if (local_id =3D=3D irm_id)
> 		allocate_broadcast_channel(card, generation);
>=20
> +	/*
> +	 * Some devices suspend their ports while being connected to an inactive
> +	 * host adapter, i.e. if connected before the low-level driver is
> +	 * loaded.  They become visible either when physically unplugged and
> +	 * replugged, or when receiving a resume packet.  Send one once.
> +	 */
> +	if (!card->resume_packet_sent)
> +		card->resume_packet_sent =3D
> +		    fw_send_resume_packet(card, local_id, generation) =3D=3D 0;
>  out:
> 	fw_node_put(root_node);
>  out_put_card:
> Index: b/drivers/firewire/core-transaction.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -451,10 +451,28 @@ static struct fw_packet phy_config_packe
> 	.callback	=3D transmit_phy_packet_callback,
> };
>=20
> +static int send_phy_packet(struct fw_card *card, int generation, u32 dat=
a)
> +{
> +	long timeout =3D DIV_ROUND_UP(HZ, 10);
> +
> +	mutex_lock(&phy_config_mutex);
> +
> +	phy_config_packet.header[1] =3D data;
> +	phy_config_packet.header[2] =3D ~data;
> +	phy_config_packet.generation =3D generation;
> +	INIT_COMPLETION(phy_config_done);
> +
> +	card->driver->send_request(card, &phy_config_packet);
> +	timeout =3D wait_for_completion_timeout(&phy_config_done, timeout);
> +
> +	mutex_unlock(&phy_config_mutex);
> +
> +	return timeout =3D=3D 0 ? -EIO : 0;
> +}
> +
> void fw_send_phy_config(struct fw_card *card,
> 			int node_id, int generation, int gap_count)
> {
> -	long timeout =3D DIV_ROUND_UP(HZ, 10);
> 	u32 data =3D PHY_IDENTIFIER(PHY_PACKET_CONFIG);
>=20
> 	if (node_id !=3D FW_PHY_CONFIG_NO_NODE_ID)
> @@ -471,17 +489,13 @@ void fw_send_phy_config(struct fw_card *
> 	}
> 	data |=3D PHY_CONFIG_GAP_COUNT(gap_count);
>=20
> -	mutex_lock(&phy_config_mutex);
> -
> -	phy_config_packet.header[1] =3D data;
> -	phy_config_packet.header[2] =3D ~data;
> -	phy_config_packet.generation =3D generation;
> -	INIT_COMPLETION(phy_config_done);
> -
> -	card->driver->send_request(card, &phy_config_packet);
> -	wait_for_completion_timeout(&phy_config_done, timeout);
> +	send_phy_packet(card, generation, data);
> +}
>=20
> -	mutex_unlock(&phy_config_mutex);
> +int fw_send_resume_packet(struct fw_card *card, int node_id, int generat=
ion)
> +{
> +	return send_phy_packet(card, generation,
> +			       (node_id & 0x3f) << 24 | 0xf << 18);
> }
>=20
> static struct fw_address_handler *lookup_overlapping_address_handler(
> Index: b/drivers/firewire/core.h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/core.h
> +++ b/drivers/firewire/core.h
> @@ -236,6 +236,7 @@ void fw_fill_response(struct fw_packet *
> #define FW_PHY_CONFIG_CURRENT_GAP_COUNT	-1
> void fw_send_phy_config(struct fw_card *card,
> 			int node_id, int generation, int gap_count);
> +int fw_send_resume_packet(struct fw_card *card, int node_id, int generat=
ion);
>=20
> static inline bool is_ping_packet(u32 *data)
> {
> Index: b/include/linux/firewire.h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/include/linux/firewire.h
> +++ b/include/linux/firewire.h
> @@ -127,6 +127,7 @@ struct fw_card {
> 	int bm_generation;
> 	int bm_node_id;
> 	bool bm_abdicate;
> +	bool resume_packet_sent;
>=20
> 	bool priority_budget_implemented;	/* controller feature */
> 	bool broadcast_channel_auto_allocated;	/* controller feature */
>=20
>=20
> --=20
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- --=3D=3D-
> http://arcgraph.de/sr/


--Apple-Mail=_7E55B1C3-7BF4-4F7F-BF16-A2AC7191F214
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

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

--Apple-Mail=_7E55B1C3-7BF4-4F7F-BF16-A2AC7191F214--



