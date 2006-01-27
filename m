Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DA9951.1000307@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>
	 <43DA9951.1000307@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-hobteUbIbWXCQIREN1EY"
Message-Id: <1138400033.20521.21.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 14:15:04 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-hobteUbIbWXCQIREN1EY
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 23:06 +0100, Stefan Richter wrote:

> Do you need to do so? I am somehow not convinced. What is it what you=20
> need ieee1394's interface to the driver core for?

Because I want my mem1394 devices to show up in the right place in the
device tree/be linked correctly to the struct node_entry?

johannes

--=-hobteUbIbWXCQIREN1EY
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9qbIKVg1VMiehFYAQLpAw/9G6LUNBBWAjpN3oUYrtlofWXQVQSHiCE5
Gw+L1Bu/0PpCv73JcYWZB+DGmvzJU6zlSsWfEQBXySkWMrBGKzCgKqLbsCcJCmF3
Ytls9WXrCHABM/P7S4HezUQZev5lgAVuk98Aq5rcnm8y5hLWcyt389wOivekUi1/
wQeaI0zOfhigny2chfdS6W5qyc7+bS4b44f3d+cq7GtuNBa2vY3tyQ+U39rpbovw
lvxlX9XcWKl2r+MvKTtc+YttQn9B+kOsLVgpoBVz1DmKT1qLV9xS+QCQbNU8k8oL
NoBo/+d91STABg7IxFd/rpDKn67JswpsVL6wTA+f6jF1lli5cHDp4H9RN9+qM0Dp
zy4GoeCLkSdnR+BhOV2ip7vrOaESXa/7v7DKPv1lnIXGs98fai+frc4SBOxrNpjR
hx8Rn6xsACvWuNTH/8epiTfPqwWFGiMQ/HKyv4jLIAueZpJh9ufQU8AvuGKMdYW0
ztPM54SL4Kx+HcTuhLFInFEcnuYpPm8DHOqfGVz07UbsdrAemzUGjxInpjE/k0xt
BR6w6MhmnDORdAl50joSApnQqYX8mWALo1ug9qQpXbKDJrsF0H8Hx+8d/ESUOUzI
kcpdNBpo+wvCbqPeewoHg4h81sO/3WjjQmH7QXZHcycQBr7aXEOIdsmwhVCtvhBU
Jn2vKwEU+ZY=
=JY5U
-----END PGP SIGNATURE-----

--=-hobteUbIbWXCQIREN1EY--




