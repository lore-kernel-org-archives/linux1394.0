Date: Mon, 11 Jul 2011 01:30:47 +0200
From: =?ISO-8859-10?Q?Bj=F8rn_Forbord?= <bforbord@broadpark.no>
Subject: Re: [PATCH] firewire: ohci: do not bind to Pinnacle or Fujitsu HCI,
	prevent panic
In-reply-to: <20110711012422.1e585783@stein>
Message-id: <4E1A3627.9020606@broadpark.no>
MIME-version: 1.0
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info> <20110612210111.3e979131@stein>
	<4DF528CF.50407@bourrigaud.info> <20110709235410.08004e5d@stein>
	<4E1A161D.1050304@ladisch.de> <20110711012422.1e585783@stein>
Content-type: text/plain; charset="ISO-8859-10"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, linux1394-devel@lists.sf.net, linux-kernel@vger.kernel.org

I saw these mails just now and it's late.  I will check my machine and=20
answer tomorrow

Best regards

Bj=F8rn

Den 11. juli 2011 01:24, skrev Stefan Richter:
> When firewire-ohci is bound to a Pinnacle MovieBoard, eventually a
> "Register access failure" is logged and an interrupt storm or a kernel
> panic happens.  https://bugzilla.kernel.org/show_bug.cgi?id=3D36622
>
> Until this is sorted out (if that is going to succeed at all), let's
> just prevent firewire-ohci from touching these devices.
>
> This device with link layer PCI IDs 11bd:0015 and 1394 PHY IDs
> 00000e:086613 is apparently a Fujitsu MB86613 --- hence the PHY IDs.
> Therefore, blacklist the MB86613 too (PCI IDs 10cf:200c).  We only check
> the vendor ID because there is no other Fujitsu OHCI-1394 PCI device
> known besides this one.
>
> Signed-off-by: Stefan Richter<stefanr@s5r6.in-berlin.de>
> Cc:<stable@kernel.org>
> ---
> Supersedes patch "firewire: ohci: do not bind to Pinnacle cards, prevent =
panic"
>
>   drivers/firewire/ohci.c |    8 ++++++++
>   1 file changed, 8 insertions(+)
>
> Index: b/drivers/firewire/ohci.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -260,6 +260,8 @@ static inline struct fw_ohci *fw_ohci(st
>
>   static char ohci_driver_name[] =3D KBUILD_MODNAME;
>
> +#define PCI_VENDOR_ID_FUJITSU		0x10cf
> +#define PCI_VENDOR_ID_PINNACLE_SYSTEMS	0x11bd
>   #define PCI_DEVICE_ID_AGERE_FW643	0x5901
>   #define PCI_DEVICE_ID_JMICRON_JMB38X_FW	0x2380
>   #define PCI_DEVICE_ID_TI_TSB12LV22	0x8009
> @@ -3202,6 +3204,12 @@ static int __devinit pci_probe(struct pc
>   	int i, err;
>   	size_t size;
>
> +	if (dev->vendor =3D=3D PCI_VENDOR_ID_FUJITSU ||
> +	    dev->vendor =3D=3D PCI_VENDOR_ID_PINNACLE_SYSTEMS) {
> +		dev_err(&dev->dev, "Controller type is not yet supported\n");
> +		return -ENOSYS;
> +	}
> +
>   	ohci =3D kzalloc(sizeof(*ohci), GFP_KERNEL);
>   	if (ohci =3D=3D NULL) {
>   		err =3D -ENOMEM;
>
>


