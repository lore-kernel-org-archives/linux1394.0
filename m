From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: MacAlly external HD enclosure not working
Message-Id: <20040825085348.5973a8f7.hvilleneuve@cvds.com>
In-Reply-To: <9cf7jrn75ga.fsf@rogue.ncsl.nist.gov>
References: <4D3D01EC-F625-11D8-95B1-00039303BE58@s5r6.in-berlin.de>
	<9cf7jrn75ga.fsf@rogue.ncsl.nist.gov>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 25 05:55:34 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
   I wrote a small utility to dump the config ROM, in a tree-like manner or=
 as a HEX and ASCII dump. It's available here:

        http://www.hugovil.com/en/fwcrv

   Hugo.


On Wed, 25 Aug 2004 08:44:21 -0400
Ian Soboroff <ian.soboroff@nist.gov> wrote:

> Stefan Richter <stefanr@s5r6.in-berlin.de> writes:
>=20
> >> CSR ROM Info
> >> ------------
> >> GUID: 0x0000000000000000
> >> Node Capabilities: 0x00000000
> >> Vendor ID: 0x00000000
> >> Unit Spec ID: 0x00000000
> >> Unit SW Version: 0x00000000
> >> Model ID: 0x00000000
> >> Nr. Textual Leafes: 0
> >>
> >> Vendor: (null)
> >> Textual Leafes:
> >
> > Alas, both gscanbus and the ieee1394 driver's nodemgr did
> > not succeed to read the ROM. (According to the log in your
> > previous mail, the nodemgr attempted to read it indeed but
> > failed with an unspecific message about a parse error.) The
> > nodemgr needs the ROM to decide which protocol driver to
> > bind to a unit, e.g. sbp2 if unit spec id =3D 0x609e and unit
> > sw version =3D 0x10483.
> >
> > If I understand correctly how gscanbus works, it has an own
> > little routine to fetch and interpret the ROM. This indicates
> > that the HD enclosure really did not construct a (valid)
> > config ROM.
>=20
> Is there a way to use the raw1394 device to just dump the ROM space?
> We could see if either the ROM is bad, or just screwy such that the
> interpreters choke on it.
>=20
> Ian
>=20
>=20
>=20
> -------------------------------------------------------
> SF.Net email is sponsored by Shop4tech.com-Lowest price on Blank Media
> 100pk Sonic DVD-R 4x for only $29 -100pk Sonic DVD+R for only $33
> Save 50% off Retail on Ink & Toner - Free Shipping and Free Gift.
> http://www.shop4tech.com/z/Inkjet_Cartridges/9_108_r285
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--=20
------------------------------------
 Hugo Villeneuve
 Concepteur de produits, mat=E9riel /
 Product developer, hardware

 CVDS Inc.
 (514) 426-7879 ext.242
 hvilleneuve@cvds.com
 www.cvds.com
------------------------------------



