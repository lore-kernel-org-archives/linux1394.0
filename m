From: Olaf Hering <olh@suse.de>
Subject: Re: PCILynx driver on big-endian
Message-ID: <20040720114308.GA20521@suse.de>
References: <20040305235832.GA1082@phunnypharm.org> <20040306144215.GA23771@suse.de> <20040306171629.GC1082@phunnypharm.org> <20040720104708.GB11248@suse.de> <Pine.GSO.4.58.0407201327150.20387@waterleaf.sonytel.be>
Mime-Version: 1.0
In-Reply-To: <Pine.GSO.4.58.0407201327150.20387@waterleaf.sonytel.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 20 04:44:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Ben Collins <bcollins@debian.org>, Linux/PPC Development <linuxppc-dev@lists.linuxppc.org>, linux1394-devel@lists.sourceforge.net

 On Tue, Jul 20, Geert Uytterhoeven wrote:

> On Tue, 20 Jul 2004, Olaf Hering wrote:
> > Did the pcilynx driver ever work on ppc?
> > The B&W G3 Macs have an onboard Opti chip, I doubt it ever worked.
> >
> > Its better to hide it.
> >
> >
> > Index: Kconfig
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > --- Kconfig	(revision 1233)
> > +++ Kconfig	(working copy)
> > @@ -72,7 +72,7 @@
> >
> >  config IEEE1394_PCILYNX
> >  	tristate "Texas Instruments PCILynx support"
> > -	depends on PCI && IEEE1394 && I2C
> > +	depends on PCI && IEEE1394 && I2C && !PPC_PMAC
>=20
> Or to better show there's a problem: ... && (!PPC_PMAC || BROKEN)

That will hide it everywhere? && (0 || 1)

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



