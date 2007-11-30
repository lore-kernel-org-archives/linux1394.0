Message-ID: <47506475.4080300@redhat.com>
Date: Fri, 30 Nov 2007 14:28:53 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
	<4743400D.2060508@s5r6.in-berlin.de>	<1195591135.23387.26.camel@aries.csail.mit.edu>
	<1195699278.6452.20.camel@spiff>
In-Reply-To: <1195699278.6452.20.camel@spiff>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig9ACEA309DF0855A3FDE67BF4"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <ddouxcha@is.naist.jp>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9ACEA309DF0855A3FDE67BF4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Damien Douxchamps wrote:
> Hello David, all,
>=20
> On Tue, 2007-11-20 at 15:38 -0500, David Moore wrote:
>> I'm not sure what the bottleneck is, but if it was the kmalloc, it could
>> be alleviated by using a buffer pool rather than using kmalloc for every
>> buffer.  The memcpy might not be a serious performance issue.
>>
>> Either way, I suppose the true question is:  Is it possible to achieve a
>> zero-copy iso implementation on juju with the current userspace API?
>>
>> If the answer is no, I presume the choices are: 1) change the API or 2)
>> accept slightly lower performance with OHCI 1.0 under Juju than with the
>> old stack.
>=20
> Having a DMA capture that's not zero-copy is a serious drawback. Larger
> PCs may not be in big trouble, but embedded systems (e.g. robots) using
> firewire cameras will probably not like this. If the 30% CPU usage that
> Jarod observed refers to capture only (no conversion, IOW not coriander)
> then juju is not suitable for IIDC cameras, at least not yet ;)
>=20
> I'm not familiar at all with the kernel-space code of 1394 so I can't
> help much there. But I can do some benchmarking with a number of
> different cameras, hubs, etc... if it may help.

I just posted an updated patch that does zero-copy, which dropped that
30% usage on my 1GHz Via C3 down to 13%. Are we getting closer to the
right ballpark for embedded? :)

--=20
Jarod Wilson
jwilson@redhat.com



--------------enig9ACEA309DF0855A3FDE67BF4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHUGR1tO+bni+75QMRAjAxAJwMPugOdnv7wTLL0nxBxaHqrdgI2gCfb6m8
ZwV7tWmhsi8uZyReoK/yhAo=
=1Irz
-----END PGP SIGNATURE-----

--------------enig9ACEA309DF0855A3FDE67BF4--



