Message-ID: <45B542C3.3030108@s5r6.in-berlin.de>
Date: Tue, 23 Jan 2007 00:03:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] firewire: amended patch series
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
	<59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>
In-Reply-To: <59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> On 1/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Can't run-time test because I merely get "fw_core: Unsolicited response"
>> when I plug in an SBP-2 device on 2.6.20-rc3 with firewire patches up to
>> the build fixes from December (i.e. without the new patches here).
>> Hadn't time to investigate yet.
>=20
> Yeah, I just saw that on a VIA chipset here.  Is that what you're
> using, or did you see it on onther controllers?  It should be easy
> enough to track down, I'll take a look.

Just popped in a NEC based card. It gets to successfully read the cache
type of the HDD, then throws a few
  fw_sbp2: agent died, issuing agent reset
  fw_sbp2: agent reset write rcode=3D0
and can't read the partition table. Then, "rmmod fw_sbp2" gets stuck in
a SCSI core error recovery loop for a while. I'm always amazed how
tirelessly the SCSI core takes already offlined devices offline.

Alas I don't remember when it was that it worked for me perfectly. With
an older kernel? With a TI card which I can't test right now?

BTW, the fw-sbp2 vs. fw_sbp2 naming thing makes me wonder.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D-=3D=3D-
http://arcgraph.de/sr/



