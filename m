Message-ID: <45ED7E81.5060002@redhat.com>
Date: Tue, 06 Mar 2007 09:45:21 -0500
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] Scheduled removal of SA_xxx interrupt flags fixups 3
References: <tkrat.fe9aa77da3ab3b81@s5r6.in-berlin.de>
In-Reply-To: <tkrat.fe9aa77da3ab3b81@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> The below patch came via -mm.  I'll pick it up for linux1394-2.6.git.
>=20
> A pro pos, I think I will finally construct a Juju topic branch in
> linux1394-2.6.git.  This branch which will get infrequent merges from
> Linus' releases (only when there are relevant API changes) but will be
> frequently merged to the master branch.  That way I can have a fixed
> history of Juju but can rebuild the master branch whenever suitable, as
> master mostly serves as -mm outlet.

OK, yeah, that sounds like a better arrangement.  I have a series of patche=
s=20
and a first attempt at a libraw1394 emulation library in the queue here, I'=
ll=20
try to send it out as soon as possible.

> From: Thomas Gleixner <tglx@linutronix.de>
> Subject: Scheduled removal of SA_xxx interrupt flags fixups 3
>=20
> The obsolete SA_xxx interrupt flags have been used despite the scheduled
> removal.  Fixup the remaining users in -mm.
>=20
> Signed-off-by: Thomas Gleixner <tglx@linutronix.de>
> Acked-by: Ingo Molnar <mingo@elte.hu>
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> ---
>=20
>  drivers/firewire/fw-ohci.c |    2 +-
>  1 files changed, 1 insertion(+), 1 deletion(-)
>=20
> diff -puN drivers/firewire/fw-ohci.c~scheduled-removal-of-sa_xxx-interrup=
t-flags-fixups-5 drivers/firewire/fw-ohci.c
> --- a/drivers/firewire/fw-ohci.c~scheduled-removal-of-sa_xxx-interrupt-fl=
ags-fixups-5
> +++ a/drivers/firewire/fw-ohci.c
> @@ -1101,7 +1101,7 @@ static int ohci_enable(struct fw_card *c
>  	reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
>=20=20
>  	if (request_irq(dev->irq, irq_handler,
> -			SA_SHIRQ, ohci_driver_name, ohci)) {
> +			IRQF_SHARED, ohci_driver_name, ohci)) {
>  		fw_error("Failed to allocate shared interrupt %d.\n",
>  			 dev->irq);
>  		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
> _

Looks good to me.

Signed-off-by: Kristian H=C3=B8gsberg <krh@redhat.com>

thanks,
Kristian




