Date: Sun, 14 Aug 2011 12:37:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394] retry raw1394_read/write/lock/lock64 with
	delays after ack-busy
Message-ID: <20110814123751.5261c2f4@stein>
In-Reply-To: <1498317.ocMFmz0LZQ@nano>
References: <1397386.z0JjEZQvmx@nano> <20110813174420.34d342d8@stein>
	<20110813185405.5e627915@stein> <1498317.ocMFmz0LZQ@nano>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Aug 13 Ren=C3=A9 Fritz wrote:
> > With this and the kernel patch, dvgrab, kdenlive, and kino work fine fo=
r me.
>=20
> I can confirm that.

Good.  So, longer delays between retries than those in libavc1394 and
libiec61883 are the way to go, without changes in these libraries or
in the applications.

Before I send all this upstream though, I am going to try what it takes to
implement it deeper down in firewire-core's core-transaction.c.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- -=3D=3D=3D-
http://arcgraph.de/sr/



