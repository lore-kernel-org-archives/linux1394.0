Message-ID: <44EAD68A.7040302@s5r6.in-berlin.de>
Date: Tue, 22 Aug 2006 12:03:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] nodemgr safety
References: <B24387D33D980A478A2BE113479D3D46C2D187@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D46C2D187@SERVER-FILE-4>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Cc: linux1394-devel@lists.sourceforge.net

H=E4nel Matthias wrote:
>=20
> today we have found a problem in the nodemgr code. It seems that=20
> there are more force_root packets than necessary. This causes=20
> problems under certain circumstances since our software performs
> it's own gap count optimization witch is lost after the force_root
> is performed. In this case the Host (PC) is already IRM and=20
> force_root is not necessary. We actually, did not test this patch
> by now. What do you think about this minor optimization?
>=20
> --- ieee1394_orig/nodemgr.c	Mon Aug  7 06:18:54 2006
> +++ ieee1394/nodemgr.c	Tue Aug 22 11:00:17 2006
> @@ -1541,7 +1541,8 @@

You could use the -p option of diff to make patches more informative.

>  			   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
>  			   &bc, sizeof(quadlet_t));
>=20=20
> -	if (status < 0 || !(be32_to_cpu(bc) & 0x80000000)) {
> +	if (status < 0 || !(be32_to_cpu(bc) & 0x80000000)
> +            && host->irm_id !=3D host->node_id ) {
>  		/* The current irm node does not have a valid BROADCAST_CHANNEL
>  		 * register and we do, so reset the bus with force_root set */
>  		HPSB_DEBUG("Current remote IRM is not 1394a-2000 compliant,
> resetting...");

I think this patch is not necessary. There is

	if (hpsb_disable_irm || host->is_irm)
		return 1;

just a few lines above which should already do what you want.

Moreover, (status < 0 || !(be32_to_cpu(bc) & 0x80000000)) should be
false anyway if the local node is IRM, unless something bad happened to
the bus in the meantime.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D--- =3D-=3D=3D-
http://arcgraph.de/sr/



