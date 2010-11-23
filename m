Message-ID: <4CEB7CD8.6000206@ladisch.de>
Date: Tue, 23 Nov 2010 09:35:36 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: AR rewrite
References: <4CE4E5AD.6060100@ladisch.de>	<1290396143.24787.1.camel@maxim-laptop>	<20101122145243.1b9609b7@stein>	<4CEA7F03.3020708@ladisch.de>
	<20101122210737.1d687946@stein>
In-Reply-To: <20101122210737.1d687946@stein>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Nov 22 Clemens Ladisch wrote:
> > Stefan Richter wrote:
> > > Actually I plan to submit my cheap 2x4K -> 2x8K patch=C2=B9 as an int=
erim
> > > solution for 2.6.37, since it (a) solves the 4K payload problem and
> > > seems to marginally help with AR bandwidth and (b) did not regress
> > > for me on any of the controllers that I have here.  Any objections?
> >=20
> > Not really, but there is that larger-than-4KB-buffers problem on the
> > Apple K2 and allegedly the LSI FW643.
>=20
> FW643 rev 07 is fine here.  Is there information about the K2 FireWire
> part available somewhere?

I was referring to the two issues mentioned in
<http://marc.info/?l=3Dlinux1394-devel&m=3D128397692827668>.


Regards,
Clemens



