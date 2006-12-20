Date: Tue, 19 Dec 2006 22:20:30 -0600
From: Robert Hancock <hancockr@shaw.ca>
Subject: Re: [PATCH 3/4] Add driver for OHCI firewire host controllers.
In-reply-to: <fa.4xX+iXSBwItlW4ONHWvAYR6m5+c@ifi.uio.no>
Message-id: <4588BA0E.1080801@shaw.ca>
MIME-version: 1.0
References: <fa.4xX+iXSBwItlW4ONHWvAYR6m5+c@ifi.uio.no>
Content-type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Kristian H=C3=B8gsberg wrote:
> Signed-off-by: Kristian Hoegsberg <krh@redhat.com>
> ---
>  drivers/firewire/Kconfig   |   11=20
>  drivers/firewire/Makefile  |    1=20
>  drivers/firewire/fw-ohci.c | 1394 ++++++++++++++++++++++++++++++++++++++=
++++++
>  drivers/firewire/fw-ohci.h |  152 +++++
>  4 files changed, 1558 insertions(+), 0 deletions(-)
>=20

..

> +static struct pci_driver fw_ohci_pci_driver =3D {
> +	.name		=3D ohci_driver_name,
> +	.id_table	=3D pci_table,
> +	.probe		=3D pci_probe,
> +	.remove		=3D pci_remove,
> +};

How about suspend/resume support? Lots of laptops have OHCI 1394 and=20
full suspend/resume support is something that the current ohci1394=20
driver lacks.

--=20
Robert Hancock      Saskatoon, SK, Canada
To email, remove "nospam" from hancockr@nospamshaw.ca
Home Page: http://www.roberthancock.com/





