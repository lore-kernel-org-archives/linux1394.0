Message-ID: <45B53D7F.8040709@s5r6.in-berlin.de>
Date: Mon, 22 Jan 2007 23:41:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 7/7] firewire: fw-ohci: remove unnecessary macro
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>	
	<tkrat.b7cedd2eb491b678@s5r6.in-berlin.de>
	<59ad55d30701221319o5981a3e2y33193086e2068e4f@mail.gmail.com>
In-Reply-To: <59ad55d30701221319o5981a3e2y33193086e2068e4f@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> On 1/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> @@ -23,6 +23,7 @@
>>  #include <linux/init.h>
>>  #include <linux/interrupt.h>
>>  #include <linux/pci.h>
>> +#include <linux/pci_ids.h>
>=20
> This is pulled in by linux/pci.h, though.

Hmm. Shouldn't a .c or .h file which uses some definition or declaration
include the necessary header file directly and not care for which file
its includes do include?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D-=3D=3D-
http://arcgraph.de/sr/



