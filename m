Date: Mon, 5 Jul 2021 22:27:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH -next] firewire: net: remove unused variable 'guid'
Message-ID: <20210705222737.6a2f9949@kant>
In-Reply-To: <20210514064438.66456-1-pulehui@huawei.com>
References: <20210514064438.66456-1-pulehui@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pu Lehui <pulehui@huawei.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.or

On May 14 Pu Lehui wrote:
> GCC reports the following warning with W=3D1:
>=20
> drivers/firewire/net.c:493:9: warning:
>  variable =E2=80=98guid=E2=80=99 set but not used [-Wunused-but-set-varia=
ble]
>   493 |  __be64 guid;
>       |         ^~~~
>=20
> This variable is not used in function , this commit
> remove it to fix the warning.
>=20
> Signed-off-by: Pu Lehui <pulehui@huawei.com>

Thanks.  I already had a similar patch from somebody else, but noticed now
that yours is more complete.  I committed your patch now instead of the
older one.

> ---
>  drivers/firewire/net.c | 4 ----
>  1 file changed, 4 deletions(-)
>=20
> diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
> index 715e491dfbc3..4c3fd2eed1da 100644
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
> @@ -488,9 +488,7 @@ static int fwnet_finish_incoming_packet(struct net_de=
vice *net,
>  					struct sk_buff *skb, u16 source_node_id,
>  					bool is_broadcast, u16 ether_type)
>  {
> -	struct fwnet_device *dev;
>  	int status;
> -	__be64 guid;
>=20=20
>  	switch (ether_type) {
>  	case ETH_P_ARP:
> @@ -503,7 +501,6 @@ static int fwnet_finish_incoming_packet(struct net_de=
vice *net,
>  		goto err;
>  	}
>=20=20
> -	dev =3D netdev_priv(net);
>  	/* Write metadata, and then pass to the receive level */
>  	skb->dev =3D net;
>  	skb->ip_summed =3D CHECKSUM_NONE;
> @@ -512,7 +509,6 @@ static int fwnet_finish_incoming_packet(struct net_de=
vice *net,
>  	 * Parse the encapsulation header. This actually does the job of
>  	 * converting to an ethernet-like pseudo frame header.
>  	 */
> -	guid =3D cpu_to_be64(dev->card->guid);
>  	if (dev_hard_header(skb, net, ether_type,
>  			   is_broadcast ? net->broadcast : net->dev_addr,
>  			   NULL, skb->len) >=3D 0) {



--=20
Stefan Richter
-=3D=3D=3D=3D=3D=3D--=3D-=3D -=3D=3D=3D --=3D-=3D
http://arcgraph.de/sr/



