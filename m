From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: amdtp reception in libiec61883
Message-Id: <20040622091748.23a6fb4b.hvilleneuve@cvds.com>
In-Reply-To: <1087689279.30351.211.camel@kino.dennedy.org>
References: <1087174089.30348.24.camel@kino.dennedy.org>
	<40D22385.9050706@bitplanet.net>
	<20040618000407.238c190a.hugo@hugovil.com>
	<1087689279.30351.211.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 06:18:21 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Dan,

	I started implementing amdtp reception in libiec61883. I should have a wor=
king version in a few days. Compared to xmit, we cannot pass as arguments t=
o the init function the sampling rate, dimension, format, etc, but these in=
formations can be deduced from the CIP header and label of isochronous pack=
ets. So I'm planning to fill in the amdtp structure informations when we re=
ceive the first packet only. But maybe the application could pass as argume=
nt to the init function the number of audio channels it wants to receive (w=
hich can be lower or equal to the actual number of audio channels received)=
, as well as the desired format of 16, 24 or 32-bits (which can be differen=
t than what is actually received in the isochronous packet).

	What do you think?

	Hugo.

On Sat, 19 Jun 2004 19:54:39 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> On Fri, 2004-06-18 at 00:04, Hugo Villeneuve wrote:
> > I'm already doing amdtp reception using the new raw1394 iso api, and
> > effectively it is very simple to implement. I could have at look at
> > implementing this in libiec61883 if you want.
>=20
> I noticed in the libiec61883 log, there are patches you contributed. It
> would be great if you can contribute amdtp receive as well. Thanks for
> becoming a team player on this project!=20
>=20
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by The 2004 JavaOne(SM) Conference
> Learn from the experts at JavaOne(SM), Sun's Worldwide Java Developer
> Conference, June 28 - July 1 at the Moscone Center in San Francisco, CA
> REGISTER AND SAVE! http://java.sun.com/javaone/sf Priority Code NWMGYKND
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



