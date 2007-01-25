Message-ID: <45B8FC0E.9060203@s5r6.in-berlin.de>
Date: Thu, 25 Jan 2007 19:50:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 11/13] Make sure we wait for DMA to stop before we
	reprogram it.
References: <20070125065149.GK2840@dinky.bitplanet.net>
In-Reply-To: <20070125065149.GK2840@dinky.bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=C3=B8gsberg wrote:
> --- a/drivers/firewire/fw-ohci.c
> +++ b/drivers/firewire/fw-ohci.c
> @@ -170,6 +170,8 @@ extern inline struct fw_ohci *fw_ohci(struct fw_card =
*card)
>  #define OHCI1394_PCI_HCI_Control	0x40
>  #define SELF_ID_BUF_SIZE		0x800
>=20=20
> +#define MAX_STOP_CONTEXT_LOOPS		1000
> +
...
> @@ -290,12 +299,14 @@ static void ar_context_tasklet(unsigned long data)
...
> +	/* Make sure the active bit is 0 before we reprogram the DMA. */
> +	for (i =3D 0; i < MAX_STOP_CONTEXT_LOOPS; i++)
> +		if (!(reg_read(ctx->ohci,
> +			       ctx->control_clear) & CONTEXT_ACTIVE))
> +			break;
> +	if (i =3D=3D MAX_STOP_CONTEXT_LOOPS)
> +		fw_error("Failed to stop ar context\n");
>=20=20
> -	reg_write(ctx->ohci, ctx->control_clear, CONTEXT_RUN);
>  	ar_context_run(ctx);
>  }

Hm. Can't the tasklet be re-scheduled or something instead of burning
bus cycles in a storm of MMIO reads?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D--=3D
http://arcgraph.de/sr/



