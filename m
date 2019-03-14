Date: Thu, 14 Mar 2019 11:00:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: mark expected switch fall-throughs
Message-ID: <20190314110038.7ef825de@kant>
In-Reply-To: <20190211180356.GA27613@embeddedor>
References: <20190211180356.GA27613@embeddedor>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Kees Cook <keescook@chromium.org>, Mathieu Malaterre <malat@debian.org>

(added Cc: Mathieu Malaterre, who sent a patch which is a subset of this)

On Feb 11 Gustavo A. R. Silva wrote:
> In preparation to enabling -Wimplicit-fallthrough, mark switch
> cases where we are expecting to fall through.
>=20
> This patch fixes the following warnings:
>=20
> drivers/firewire/core-device.c: In function =E2=80=98set_broadcast_channe=
l=E2=80=99:
> drivers/firewire/core-device.c:969:7: warning: this statement may fall th=
rough [-Wimplicit-fallthrough=3D]
>     if (data & cpu_to_be32(1 << 31)) {
>        ^
> drivers/firewire/core-device.c:974:3: note: here
>    case RCODE_ADDRESS_ERROR:
>    ^~~~
> drivers/firewire/core-iso.c: In function =E2=80=98manage_channel=E2=80=99:
> drivers/firewire/core-iso.c:308:7: warning: this statement may fall throu=
gh [-Wimplicit-fallthrough=3D]
>     if ((data[0] & bit) =3D=3D (data[1] & bit))
>        ^
> drivers/firewire/core-iso.c:312:3: note: here
>    default:
>    ^~~~~~~
> drivers/firewire/core-topology.c: In function =E2=80=98count_ports=E2=80=
=99:
> drivers/firewire/core-topology.c:69:23: warning: this statement may fall =
through [-Wimplicit-fallthrough=3D]
>     (*child_port_count)++;
>     ~~~~~~~~~~~~~~~~~~~^~
> drivers/firewire/core-topology.c:70:3: note: here
>    case SELFID_PORT_PARENT:
>    ^~~~
>=20
> Warning level 3 was used: -Wimplicit-fallthrough=3D3
>=20
> Notice that in some cases, the code comment is modified in
> accordance with what GCC is expecting to find.

OK, I looked up
https://gcc.gnu.org/onlinedocs/gcc-8.3.0/gcc/Warning-Options.html#index-Wim=
plicit-fallthrough
now.  I am loudly sighing and rolling my eyes...  Anyway; the last regex
listed at the Wimplicit-fallthrough=3D3 bullet point is obviously the one
you are wanting to match.

> This patch is part of the ongoing efforts to enable
> -Wimplicit-fallthrough.
>=20
> Signed-off-by: Gustavo A. R. Silva <gustavo@embeddedor.com>
> ---
>  drivers/firewire/core-device.c   | 2 +-
>  drivers/firewire/core-iso.c      | 2 +-
>  drivers/firewire/core-topology.c | 1 +
>  3 files changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-devic=
e.c
> index 7c2eed76011e..0c86548fa4a7 100644
> --- a/drivers/firewire/core-device.c
> +++ b/drivers/firewire/core-device.c
> @@ -970,7 +970,7 @@ static void set_broadcast_channel(struct fw_device *d=
evice, int generation)
>  				device->bc_implemented =3D BC_IMPLEMENTED;
>  				break;
>  			}
> -			/* else fall through to case address error */
> +			/* else, fall through - to case address error */
>  		case RCODE_ADDRESS_ERROR:
>  			device->bc_implemented =3D BC_UNIMPLEMENTED;
>  		}
> diff --git a/drivers/firewire/core-iso.c b/drivers/firewire/core-iso.c
> index 35e784cffc23..7e5c98840b80 100644
> --- a/drivers/firewire/core-iso.c
> +++ b/drivers/firewire/core-iso.c
> @@ -308,7 +308,7 @@ static int manage_channel(struct fw_card *card, int i=
rm_id, int generation,
>  			if ((data[0] & bit) =3D=3D (data[1] & bit))
>  				continue;
>=20=20
> -			/* 1394-1995 IRM, fall through to retry. */
> +			/* fall through - to retry for 1394-1995 IRM */

If you don't mind, I will apply your patch with a different wording of this
comment:

			/* fall through - It's an 1394-1995 IRM, retry. */

I'll mark my modification to your patch in the signed-off-by-tag.

>  		default:
>  			if (retry) {
>  				retry--;
> diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-top=
ology.c
> index 7db234d3fbdd..82c67e900aad 100644
> --- a/drivers/firewire/core-topology.c
> +++ b/drivers/firewire/core-topology.c
> @@ -67,6 +67,7 @@ static u32 *count_ports(u32 *sid, int *total_port_count=
, int *child_port_count)
>  		switch (port_type) {
>  		case SELFID_PORT_CHILD:
>  			(*child_port_count)++;
> +			/* fall through */
>  		case SELFID_PORT_PARENT:
>  		case SELFID_PORT_NCONN:
>  			(*total_port_count)++;

--=20
Stefan Richter
-=3D=3D=3D=3D=3D=3D---=3D=3D --=3D=3D -=3D=3D=3D-
http://arcgraph.de/sr/



