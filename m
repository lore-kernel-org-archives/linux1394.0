Subject: Re: amdtp streaming problem
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040427092740.3663f7c4.hvilleneuve@cvds.com>
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
	 <20040420092444.1eca543f.hvilleneuve@cvds.com>
	 <1083034358.1923.60.camel@kino.dennedy.org>
	 <20040427092740.3663f7c4.hvilleneuve@cvds.com>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-5xmkWN8L8oFm3tI9vWXE"
Message-Id: <1083073361.25289.83.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 27 06:44:02 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-5xmkWN8L8oFm3tI9vWXE
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2004-04-27 at 09:27, Hugo Villeneuve wrote:
> On Mon, 26 Apr 2004 22:52:38 -0400
> Dan Dennedy <dan@dennedy.org> wrote:
>=20
> > I just caught the tail end of this, and in a hurry to catch up to the
> > original problem. However, I suggest you get libiec61883 from
> > linux1394.org Subversion repository for the new way to transmit amdtp.
> > Feel free to add reception and submit a patch.
>=20
> I'm currently using amdtp transmission (from the PC to the external
> Firewire device), and this is with that part that the bug is occuring.
> I would like it to be fixed, rather than start with another way. I'm
> willing to try to fix it myself, but I'm no expert at DMA or OHCI, and
> I'm not sure where to start, so I need a little help.

Yes, but you are using the amdtp module, correct? That module is not
being maintained any more. We rarely received feedback on it, so I doubt
you will get much help. Kristian, who developed the amdtp module,
developed the amdtp part of libiec61883 recently.

> Are people using video cameras to transmit having the same kind of
> problems (transmission stops after a few seconds)?

no


--=-5xmkWN8L8oFm3tI9vWXE
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAjmNRRYZi/OsSN+sRAnxMAKDosncwx93Acbj34rBlA6va9upV4QCfTbQG
ct4nUgO8OS0aByQo5w6zAQE=
=RuH8
-----END PGP SIGNATURE-----

--=-5xmkWN8L8oFm3tI9vWXE--




