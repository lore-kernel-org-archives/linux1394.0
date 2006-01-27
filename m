Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DA927B.9020802@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de> <1138394427.20521.0.camel@localhost>
	 <43DA927B.9020802@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-0uRlc8DgR8m+J+mAhGPj"
Message-Id: <1138398456.20521.13.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 13:48:04 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-0uRlc8DgR8m+J+mAhGPj
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 22:36 +0100, Stefan Richter wrote:

> An example would be nodemgr itself. It starts one thread per 1394 bus=20
> which is woken up after each bus reset. It fetches the ROM of each node=20
> and then starts to act on units it found within nodes. Nodemgr also=20
> maintains sysfs interfaces for nodes (with ROM) and units.
>=20
> Just browse the code starting at init_ieee1394_nodemgr, if you didn't do=
=20
> so already. I don't know if any of the high level drivers is structured=20
> in a way that matches what you want to do; I am only familiar with sbp2=20
> which is certainly very different from what you need. Perhaps you would=20
> like to implement a different infrastucture than that of nodemgr's=20
> one-thread-per-host, but still, the "struct hpsb_highlevel=20
> nodemgr_highlevel" seems to be a template with which you could get starte=
d.

Yeah, but this doesn't make sense, since nodemgr handles the device
model stuff. I'm preparing a patch as explained in my other mails.

johannes

--=-0uRlc8DgR8m+J+mAhGPj
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9qU9qVg1VMiehFYAQJ2TxAAmYHadz19DgPr1hUePrWxIMevXZUYDRtb
erBy2ff8LMH/LzxHG+cxBAYnjTFDyAOquLZQT6YGko1XwVmHtPBqktDwour4tcu+
CRuHbfaUMNIQeKe8VrkEPg02rBuJqgQQwzDPc0dokHmsAU3t4Ad/yrUQETPhlbIL
Cl7YfE2Ou/H+XHl/snDuQI5altxcHnagjTYPciuP5/J8Q4OCSKhK+ZDr5fNRyxbi
CI5I6aulozjrkhocSNQ3uBIF369a+hj7gKIkaBZ4SBR7jyfQAJEnXvBf3+3L/xm1
DslzJWpFYG3mliyL0qNiR1vUXqAFTAtzk7BLoQIv7WbSH9lTNZjdivxPF/1h/Izy
n5i8gtkeRHgaIDHHvyvyTACUvc3os0zD901KWpHYGBxlctUWIJ3kClaIAsPEEhmw
8l9XUd6c2HdRbtEIW2AkzdIPXFz/cQIb13/pnrXAnNfsUErph94YTyNq29MG55qI
axsr7/VuK65fE7TpUMlNH4Tz7DgBjYWRZ/Oc62A8eiRR/NIQV8VJmc01tSPnFrei
8ZQU1dBTkmdOZluSbsCZzr/zcO17AzCzMmBAH3YdOp2a7IcA4uCq82KcvzXvKY56
nF+tK5TnloSFWnuHXf5p59uYUvPV0ZNorZGCS268/hMY3sVLHo72+651Weg5P96O
CenhpnPQc9c=
=d5uu
-----END PGP SIGNATURE-----

--=-0uRlc8DgR8m+J+mAhGPj--




