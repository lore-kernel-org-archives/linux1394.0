Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <1138396623.20521.9.camel@localhost>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-iBBgpz/pn/sX66kKCx/F"
Message-Id: <1138397089.20521.11.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 13:26:04 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-iBBgpz/pn/sX66kKCx/F
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 22:17 +0100, Johannes Berg wrote:

> How about adding a new flag IEEE1394_MATCH_NODE_ENTRY_NOT_UD so that I
> can get node entries instead of unit directory entries?
> This flag could, afaict, only be combined with IEEE1394_MATCH_VENDOR_ID
> (judging from the contents of node_entry).

Eh. Maybe I should explain a bit: the point is that nodemgr handles all
the sysfs/device tree stuff, and obviously I'll need to plug in to that
anyway, so the logical way to do this seems to enhance nodemgr with some
hooks for that.

johannes

--=-iBBgpz/pn/sX66kKCx/F
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9qPn6Vg1VMiehFYAQJFEQ/+KZUhK2ykTY7O6Z7ORXxhmtOcRYDIKHca
Yb9d9VauGiVBD77uGpjE8cHkaqAJBk3gvg4kbI27g6UiAZvx2mQscFyHgNzGKhIn
QXG0fvTAdg86/PPoMci77tXTLYZxmVyD3r/ufW6DaYXFU/lYNy7QA9cBf0mKNrLX
6VmLcriQIt/JwnW983Hpeh93QDpP6CzkkWwD7aqstQCxNvnbU+XBA+++uYK0TMDD
r4OJWVEJeHcdMLfbWzHKb0Pp/yjvjs6KCHLHm+79pVf2Nx4UNY80WI0Bo8zLhfWT
v4nJlDCSEgIFsSjZhAKjU2J6aVvsF0e98Yr+BYGoUWhG9qw63i3HDp2XsOsBFvFS
6EjPqdvOw+ZZUM46HmR/1VXC59U/46wSFKYMPoIT980OxU1YqfauEleeByvwm577
B8vFxNCUDdJkALMLD0VGOFRW2eAr6aUd5dT8PN3WYk5O8ATadpX2pua5teXp2Fx6
hTV+Bs2lwisD3PzhlquTZP370ykjR0YqvU8cyXSiwLI54Yv4dADzRlQpfZwCu2mD
cXiTmtru3Sgfyt9CXtJznnj4Gx9wbFxG5/vYZbPbpHW4FfZxXT94eVymFrqHbivj
qGsh4dxyJeeiZxQfpz8Ajs2uVOl/VpQbTg1mDXZYrNc7eF9LK6bqiT2/TiTukJfB
JgcrV1bI0RA=
=wAXQ
-----END PGP SIGNATURE-----

--=-iBBgpz/pn/sX66kKCx/F--




