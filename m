Subject: Re: [RFC 4/4] firewire: add mem1394
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43E5D599.5040503@s5r6.in-berlin.de>
References: <1138919238.3621.12.camel@localhost>
	 <1138920185.3621.24.camel@localhost>
	 <20060205004327.78926498.akpm@osdl.org>
	 <C815B7F7-75F9-404A-9358-FD6E3E08699A@mac.com>
	 <43E5D599.5040503@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-n3pMdD8n8acoywA3gIdp"
Message-Id: <1139308693.25972.6.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 05:56:01 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kyle Moffett <mrmacman_g4@mac.com>, Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

--=-n3pMdD8n8acoywA3gIdp
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2006-02-05 at 11:38 +0100, Stefan Richter wrote:

> Well, mem1394 does indeed not expose local memory. OTOH, ohci1394 does=20
> so if running with the default options.=20

But only to *other* machines on the firewire bus.

> Since sbp2 is the only=20
> beneficiary of physical DMA (besides obscure applications for which=20
> specialized kernels are acceptable), I am planning to try dynamic=20
> physical DMA filtering for sbp2, i.e. create a 3rd way to run ohci1394:=20
> Allow physical DMA to nodes which contain SBP-2 targets, disallow to all=
=20
> other nodes.

I don't see much sense in that. Then as an 'attacker', I just emulate a
harddrive and get physdma access again, no?

johannes

--=-n3pMdD8n8acoywA3gIdp
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ+h4lKVg1VMiehFYAQJAWw//TP4E8pWd+6o3NAB2CS5r7gAfACyB9Khg
5+Ca7cWcbFCmLva8TSlgcMZWduajJNNehvuzSkbW/zv1H7ZE5qwwsEAPh80mb7x1
J37/6L1TKBNLa9bxv7/dWmkqEGyiEQ5QTwrEBJVO8hLVExvJNkcn+Pb2c+PtIoRv
sftgbxYzkCHBi6xqwk7ViahYiv8UydcxjrosZllJh3E4fQ24YrbB5q9MAeLh7gzE
IkJDB+4HUaUzzRrMK2c4Xtrf3UGbh+LDm12jadkhibw/WbYufWOIP+EN0gkVOsuW
m2Q41zdBFHxAQ19l8aZbIWp3MZw2xe9LIual+WcacNBgYbZEkqlZ8GXksMjlV5in
JdlCGi2IpHoqoes4WroIZdatt0SXCo7vh4hErDvHPGYolCuu/GZCg+C8aF7hug2B
7nAxjT7e0/aee7/UlI2D+ACuKoTPqmlIrMNSU5ZmDi8JvfRxvRJzfFJ973qOrXCJ
b0/9sz9aIuAijO9KMsW+R2RHonZvSQOMX8vGDMxTGJfaBb1DdcLS8xPX4jI5hTmo
DOCo+cnEdmcZPUnyANXd6t9gJ2UVtIWUy67Zcu+6IQtauKuRhh5UPbCyn2wHVR/d
PI0Acg5Mzvc6Vt1PCfQPalhbYouMx70Qp3/hF2mp8xytwN5eXc8/NlVt422akoa3
vcVYfzwKS2k=
=9isM
-----END PGP SIGNATURE-----

--=-n3pMdD8n8acoywA3gIdp--




