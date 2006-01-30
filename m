Subject: Re: per-device raw1394 interface?
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DE5D7F.1080005@s5r6.in-berlin.de>
References: <1138627419.20521.102.camel@localhost>
	 <43DE5D7F.1080005@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-lPOIsVn848Ykok00kfpN"
Message-Id: <1138647258.20521.115.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 10:55:23 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-lPOIsVn848Ykok00kfpN
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2006-01-30 at 19:39 +0100, Stefan Richter wrote:

> Jody proposed devices on a per-bus/per-node basis, not per GUID. A=20
> per-GUID approach would be interesting too. Could it be implemented on=20
> top of the per-node approach in userspace?

Don't think so, since the kernel still has to verify GUIDs after bus
changes, if you want to be secure against malicious users, otherwise a
user could keep a device open and wait for a bus reset...

>   - userspace helpers (udev helpers) need to get access to the config
>     ROMs in order to detect subunits and set device file permissions

Not sure why this is required -- if a user is allowed to drive a full
device then why should we still care about subunits? Or do you want to
go even finer grained to one device file per subunit? And in any case,
the parsing would have to be done in the kernel again so you get actual
devices per unit.

>   - some types of FireWire access are per-channel or broadcast (instead
>     of per-node), therefore some raw1394 devices need to be created per
>     bus

This is beyond me. So at this point I don't think I can write this
interface.

johannes

--=-lPOIsVn848Ykok00kfpN
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ95g2KVg1VMiehFYAQK9MQ//SglAn5Kqn3+Mhh9MTUkkKBuEF8uiRaS5
MwEaVpnrGqE9m+zgjGrW23DhwdSj0sX/mQu+poS+cJGl43ggwowNsQrnhgWhVoOg
ohm2UL1o1mdTy8zQLMIkUGdkUio5CsfRandArTdx2fLpKkkIwjXx2M7EzjDHQ6n4
e5oSI+FzH24D9Qb+EZShJpNlZaVukoPJiHNmFiQVeCNyGepTNMvnPuvHSu0HUftm
d5ugVby2+wR/miVCiuMEaHaO+JPWQ21F4EWtmVjB7k1jivNcokHMQny028WEH3N6
VlU9LMjoM1pVzpZqKzYICPnRDxi7DZNEZ1bBlSZmgMhmhUP6iTe4uvcQ2MRUPxOs
uqJ96LHk0+e0cg1nyaWTkRHIxmMPRZambE+9r/Jc5jBINdTvJWptLQCu4If+ThxC
zuFzx83S4i03JTMQFemkonQEu6O52nrivCDerKWn0rRmzQv6xEVc76D7I9DkbAVH
PpOysX2s0AfnGRUX4Hwzefffio4IQDqydGp2mva5P59e85FXVo4wA53l9d2aYbhg
jZw/IH/gefcfIVhopJCZNOiGPBMRuSL5LUkwQ4pKXU8RP750Wv4bdl5ajgxALije
xs0UmfnpLdJp/MgiPCHdCIugz4eMxNmkf03Lz4WKpX6pySIRNteGcMvciunde2zU
tuvoLpl+EBg=
=+Df/
-----END PGP SIGNATURE-----

--=-lPOIsVn848Ykok00kfpN--




