From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: amdtp streaming problem
In-reply-to: <1083150117.1577.12.camel@62.79.102.158.adsl.arc.worldonline.dk>
Message-id: <20040429011841.4a895840.hugo@hugovil.com>
MIME-version: 1.0
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
 <20040420092444.1eca543f.hvilleneuve@cvds.com>
 <1083034358.1923.60.camel@kino.dennedy.org>
 <20040427092740.3663f7c4.hvilleneuve@cvds.com>
 <1083073361.25289.83.camel@kino.dennedy.org>
 <20040427101552.04abe7df.hvilleneuve@cvds.com>
 <1083150117.1577.12.camel@62.79.102.158.adsl.arc.worldonline.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 28 22:22:00 2004
Content-type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>

Hi Kristian,
=09
	In trying libiec61883, using latest trunk version (version 14), I noticed =
a mismatch between the "iec61883.h" header and "amdtp.c" files:

In "iec61883.h":
     void iec61883_amdtp_recv_start(struct iec61883_amdtp *amdtp, int chann=
el);
     void iec61883_amdtp_xmit_start(struct iec61883_amdtp *amdtp, int chann=
el);

In "amdtp.c":
     iec61883_amdtp_start_xmit


 	Hugo.



iec61883_amdtp_initOn Wed, 28 Apr 2004 13:01:57 +0200
Kristian H=F8gsberg <krh@bitplanet.net> wrote:

> On Tue, 2004-04-27 at 16:15, Hugo Villeneuve wrote:
> ...
> > Yes, I use the amdtp module. I will try to fix it.
> >=20
> > Hugo.
>=20
> Hugo,
>=20
> I can only recommend using libiec61883 instead.  This library uses the
> same transmission logic as the amdtp kernel module, but runs in
> userspace and uses the new raw1394 iso api to transmit the packets.  The
> raw1394 iso api is much more robust against bus resets, and could
> potentially support other chipsets than just OHCI.
>=20
> The libiec61883 api is quite simple, check out this amdtp transmission
> example:
>=20
> http://www.linux1394.org/viewcvs/libiec61883/trunk/examples/test-amdtp.c?=
rev=3D13&view=3Dauto
>=20
> To try it, check out it out from this address:
>=20
> 	svn://svn.linux1394.org/libiec61883/trunk
>=20
> Kristian
>=20


--=20
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



