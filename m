Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DB5986.1090008@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>
	 <1138399669.20521.19.camel@localhost>  <43DB5986.1090008@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-q6QPBrkJ2fZ4Ywtcody1"
Message-Id: <1138449521.20521.38.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 03:59:03 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-q6QPBrkJ2fZ4Ywtcody1
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 2006-01-28 at 12:46 +0100, Stefan Richter wrote:

> This looks rather like a misuse of hpsb_protocol_driver to me:
>=20
>   - hpsb_protocol_driver.id_table is meant to match leaves which are
>     found in configuration ROMs' unit directories. Root leaf entries and
>     unit leaf entries are disparate sets of ROM entries.

ok. I don't really have a clue about firewire.

>   - hpsb_protocol_driver.update() only works for unit directories, not
>     for nodes.

Right.

>   - A "protocol driver" talks to units which implement a protocol...
>     A driver which binds to nodes instead of units is something different
>     from what I would call a "protocol driver"

Ok.

> Furthermore, your nodemgr extension seems incomplete. Don't you need to=20
> extend nodemgr_suspend_ne() and nodemgr_resume_ne() too?

probably.

> Also note that there will probably be no other driver which needs an=20
> extension like you are proposing. Therefore take extra care to keep your=
=20
> nodemgr as lean and clean as possible. For example, IMO you should not=20
> implement the IEEE1394_MATCH_VENDOR_ID feature if there is no driver=20
> which requires it.

Well, ok. However, the approach you proposed requires keeping another
thread around for node scanning, and, more importantly, makes it really
difficult to bind the drivers to the correct parts on the ieee1394 bus.

> In general, I would prefer if mem1394 would manage without any nodemgr=20
> extension.

Hm. Since nodemgr manages the ieee1394 bus, I don't think this is
possible.

That said, I'll abandon my patches in favour of some new node_driver
instead of abusing the protocol driver.

johannes

--=-q6QPBrkJ2fZ4Ywtcody1
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9tccKVg1VMiehFYAQJtUw//UYkN3fmGqNH8tBY2DToiLHtjLDPsNvtr
G2pVQuywtXHdKYkVWYu8BYM/PjuoPtpxIyRNC851fZZCl+xZtjuOTaYiIZ2ANFrb
7kt4OEZ3v423buAAAOcBQDPqHdOChb8rpQtDdnzrdLA+K9Dtw9rJechLHLnyOBms
ZqFszXXT31G1bk79+WzqWOaVJ/BigwBDH36zKucId3gDbx9s4mmncnrQ04aPZrpD
wAQrE8QGURc8HdkC+CPO4juYG7hntxep4v1esqbUn0IylTUpYMoeKjIFO4t2fO5v
5sBKSvaObm95ac+W7kxENh8SyEekzTQfzmhAPf+PcHaMeRCg0IhiNpxRxUbc9cUj
ZuOgF3HIYLC/GV4wVK2aqnJB87Go00/R5RDbT8EOgbqg+/4npDrGvlvucpqArBpz
iUCkCC/Um92NeSeTj+SvYyFw7rGyfV9BwvCXg79yuFg5gpGhJRW2VifGizIXMooI
rb02WEUvv+VJVt7qhB/36ZUC0auNPSNfva6B8FsDHXhUSjzzp8cBvXjRa2uD5qIn
zD27k416AOfCc8cyNW3xV4miKVJ+UlDz4cQK+Zv8kvaHHP/KITAbJDL26efGxZOY
Nbp8AFY0v7hJpaZbV6d7rZTAMt5hLhep6zzR0bGoBJF2m27bcdutlcDBgOjaurMg
fbieIajSI0k=
=yce8
-----END PGP SIGNATURE-----

--=-q6QPBrkJ2fZ4Ywtcody1--




