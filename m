Message-ID: <45897CAC.1050905@redhat.com>
Date: Wed, 20 Dec 2006 13:10:52 -0500
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] Add driver for OHCI firewire host controllers.
References: <fa.4xX+iXSBwItlW4ONHWvAYR6m5+c@ifi.uio.no>
	<4588BA0E.1080801@shaw.ca>
In-Reply-To: <4588BA0E.1080801@shaw.ca>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Hancock <hancockr@shaw.ca>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Robert Hancock wrote:
> Kristian H=C3=B8gsberg wrote:
...
>> +static struct pci_driver fw_ohci_pci_driver =3D {
>> +    .name        =3D ohci_driver_name,
>> +    .id_table    =3D pci_table,
>> +    .probe        =3D pci_probe,
>> +    .remove        =3D pci_remove,
>> +};
>=20
> How about suspend/resume support? Lots of laptops have OHCI 1394 and=20
> full suspend/resume support is something that the current ohci1394=20
> driver lacks.

Yes, good point, that needs to work too.  What I'm thinking here is that we=
=20
need to turn off the link-on bit in the self ID packets we send out and the=
n=20
generate a bus reset before we suspend.  It shouldn't be necessary to chang=
e=20
upper level drivers, the SBP-2 driver should just remaind logged in to the=
=20
storage device.  When resuming, we re-enable the link-on bit and do a bus=20
reset again, and should be back in operation.

Kristian





