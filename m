From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: libiec61883 interface change committed
Message-Id: <20040715132341.23b61256.hvilleneuve@cvds.com>
In-Reply-To: <1089862917.28844.11.camel@localhost.localdomain>
References: <1089862917.28844.11.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 15 10:24:37 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org


> I just noticed on this new system that dv transmission with rawiso is
> not working at all regardless of libiec61883 rev. I even have this old
> utility Dan Maas wrote shortly after he made rawiso, and it does not
> work either. Weird, and disturbing :( Funny thing is.. mpeg-2
> transmission is working fine. I tried different versions of libraw1394
> and kernels 2.4 and 2.6 too. This is going to be fun to debug.
>=20

I don't know if it helps, but for me isochronous transmission is broken if =
I'm using a Belkin OHCI card with an Agere chipset, and everythings works c=
orrectly if I replace that card with an Adaptec OHCI card with a TI chipset=
. Isochronous reception and asynchronous transactions work correctly for bo=
th cards thought.

	Hugo.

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



