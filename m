Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DA82E1.1040502@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-dJHh0kwrVn+JWBPLq2oy"
Message-Id: <1138394427.20521.0.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 12:42:05 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-dJHh0kwrVn+JWBPLq2oy
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 21:30 +0100, Stefan Richter wrote:
> > Eh, how would I do that? Delay allocating a bit after my .probe routine
> > is called, just in case .remove is called soon after?
>=20
> I'd say, simply implement a delay after mem1394 detected a change of the=
=20
> number of nodes on the bus(es). I suppose you won't drive mem1394 by=20
> nodemgr since mem1394 will care for nodes, not units. (While nodemgr=20
> cares for units.)

Aha! That was another thing I was wondering about :)
Is there any example driver that cares for nodes? Is there uevent/sysfs
stuff for that already?

johannes

--=-dJHh0kwrVn+JWBPLq2oy
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9qFOqVg1VMiehFYAQKVJg//VfryX/XgtkscwS4eQ/nMdybq9FCkEotC
pzbHtqxeE3jeP0aaUTlDraULF2Ox28Mqy6uHHOy3geR2RRBzxCk6uIlQKAIQtXGv
L9544X/QeOVTU1SGIB8L+S8IheuQQx2be99DwjNNMJJ9BkIu/7mWE8mQ1tgshxgw
jikzici/6YWWr7ojDuYqwoznRCJKR7RLetq/zMleDMnWRwlnehOFIbXR0ryPJHsa
ZvZe0giOgPlkBQT43jnemYpeLgE/qwDHT4rmgsZr11Q7LNQ6RoQgVLub2lm58IBK
kVZxWPZiXX4+RTu/e5wvoYIyJZHRKELG/mCWQRQCTOBVNLuwN089126ABaa82p4N
DAYL9/dKQ6Hhr8A+Yqq5QqmSv0ZYma48vI7OFAino97dQRqEScJ/D9f17PMwhPvD
qaPUOLYs4MWLO3P/xr/khbxvncFfJVd8+mHheJ0oC/sRotgJfU5WJX15H0QvZGmB
WvyqN3cZ2XAGvpj9QmEtvqWHhB8JCQRT+6gUIEaCOCCptQqQGljrfzEUcvKLRUZe
q1BkrZJElQatVoG4v8x5CAg3A9+3pSnwE+CKDKzBvnSfhfHX80y9z5uyKcmwcdYq
Pjigt1ugJBNa6Hwc3CP2w//EP/YSaOkK3oRwL7K1fd61Xi6vFo+0sFFdSDr+mFdD
uccUi5ktgeY=
=zhdr
-----END PGP SIGNATURE-----

--=-dJHh0kwrVn+JWBPLq2oy--




