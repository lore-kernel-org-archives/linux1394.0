Message-ID: <4589BA3E.30909@s5r6.in-berlin.de>
Date: Wed, 20 Dec 2006 23:33:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/4] Add core firewire stack.
References: <20061220005827.GC11746@devserv.devel.redhat.com>
In-Reply-To: <20061220005827.GC11746@devserv.devel.redhat.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

(cutting off lkml)

Kristian H=F8gsberg wrote:
> +static struct fw_card_driver dummy_driver =3D {
> +        .name            =3D "dummy",
> +	.enable          =3D dummy_enable,
> +	.update_phy_reg  =3D dummy_update_phy_reg,
> +	.set_config_rom  =3D dummy_set_config_rom,
> +        .send_request    =3D dummy_send_request,
> +        .send_response   =3D dummy_send_response,
> +	.enable_phys_dma =3D dummy_enable_phys_dma
> +};

tabs vs. spaces in the indentation
(don't resubmit, such things can be adjusted later)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D-=3D--
http://arcgraph.de/sr/



