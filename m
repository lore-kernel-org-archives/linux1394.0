content-class: urn:content-classes:message
Subject: RE: SBP-2 target mode (was Re: (no subject))
MIME-Version: 1.0
Message-ID: <5586DDC4D6DEF04CA34515FCDA8B718C4B8256@ntexchange.fillfactory.com>
From: "Joel Neys" <Joel.Neys@FillFactory.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep  2 01:12:10 2003
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Pieter Willems <Pieter.Willems@FillFactory.com>, linux1394-devel@lists.sourceforge.net

OK, we managed to compile the sources. Do you have an example of
endpoint.conf or a format description?

Joel

> -----Original Message-----
> From: Manish Singh [mailto:manish.singh@oracle.com]
> Sent: donderdag 31 juli 2003 22:50
> To: Stefan Richter
> Cc: Pieter Willems; linux1394-devel@lists.sourceforge.net
> Subject: Re: SBP-2 target mode (was Re: (no subject))
>=20
>=20
> On Wed, Jul 30, 2003 at 10:10:37PM +0200, Stefan Richter wrote:
> > On 30 Jul, Pieter Willems wrote:
> > > Is there anybody who has been working on this or who can
> tell me how
> > > to start with this?
> >=20
> > There is indeed someone working on SBP-2 target mode... but I can't
> > remember who.
>=20
> That would be me... I have some sources up at:
>=20
http://oss.oracle.com/projects/endpoint/

It generally works, but has some performance issues, which I have some
ideas how to fix.
=20
> Apart from a SBP-2 target server, which can perhaps reside in user
> space, there is some functionality in the base driver needed. Part of=20
> this is covered by the ongoing work in the config-rom branch.

Yeah, I'm waiting for that. Right now I have a hacky thing in place
which makes broad assumptions about way the driver sets up the config
rom.

-Manish


-------------------------------------------------------
This SF.Net email sponsored by: Free pre-built ASP.NET sites including
Data Reports, E-commerce, Portals, and Forums are available now.
Download today and enter to win an XBOX or Visual Studio .NET.
http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01
/01
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



