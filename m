Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DA7498.8000703@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-C7vsoiiqa58XPdcTdL4U"
Message-Id: <1138390474.5983.63.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 11:35:29 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-C7vsoiiqa58XPdcTdL4U
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 20:29 +0100, Stefan Richter wrote:

> Sounds like a natural thing to do from what I gathered from the discussio=
n of=20
> FreeBSD's fwmem device. Of course you should take care to "debounce" node=
=20
> additions and removals, i.e. not to end up with rapid successions of devi=
ce file=20
> allocation and deallocation.

Eh, how would I do that? Delay allocating a bit after my .probe routine
is called, just in case .remove is called soon after?

johannes

--=-C7vsoiiqa58XPdcTdL4U
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9p1x6Vg1VMiehFYAQIjyxAAidM+lx4E5CCfn6igufm+xZ7SlKgsPXnn
SctgQtFo4tWSODa2MPmU0rmiH1xA+TMfaF92zteisUYE7WOOkW1InP75RFD+Dba+
8QyWY/sPt7LWKvXK0cPiv3qQ+bqY0btICKLLYBa0JMaxXA4TrrPHvSn2Rf6trnqM
trEcJpmVI/BjdNQevpsQIlVnftWrbEa7BfO9imCuncZgS2of16sx1AT5puTdcS1h
F9qmIYEZm55g+V0NnTU5vFsAznet2MyW4fbMp8ipyLmRF3av+OnG+Or580aknBb7
Qih6yz3wNprkwGV12iyTka+irt5Wly8/pTVspPSrt01mfGEsd2L9lvaqfvdlUnqe
PvJUOkUV/NpUCHojElRcSJee0IdWEIHDKiyBjeaOrSqd3MKye/T6A4jlKueBN05F
FRDhU+cFJqoV7im7t3vnAD/MYz0vGYDC2R94BZzAtzDjWp1UmIdA01MRil/bo5va
22n/SR7YVfhRWkUDdia6pL69VBpGm0OZwNgI4psDj9FsR00u+YUvzZwkyqhoyyGi
DZH1y0iu8fcSlLqJlPgdCW+8S+45o1J2FFn8Pz0HR2FvHVzThF2dNnLm8P3o6w5m
6H327OX52E0CcPv8ZeV2BJHoMek3MWKx073j0UX4qCICCJAqUY6ojWADGTN4ThD/
YFfDqMxnMsE=
=lIH0
-----END PGP SIGNATURE-----

--=-C7vsoiiqa58XPdcTdL4U--




