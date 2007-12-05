Message-ID: <4756DCB1.8010908@redhat.com>
Date: Wed, 05 Dec 2007 12:15:29 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>	
	<4755C9F7.6090700@s5r6.in-berlin.de> <47560512.3030203@redhat.com>
	<1196821290.16766.5.camel@pisces.mit.edu>
In-Reply-To: <1196821290.16766.5.camel@pisces.mit.edu>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigAA72709E2C8E2F8E8B9DBCBC"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigAA72709E2C8E2F8E8B9DBCBC
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

David Moore wrote:
> On Tue, 2007-12-04 at 20:55 -0500, Jarod Wilson wrote:
>> Yuk. Getting libdc1394 and coriander onto a test box was on my todo list=
=20
>> for today. I did that much, but haven't had much of any success actually=
=20
>> using them -- you got further than I did. With libdc1394 2.0.0-rc7 and=20
>> coriander 2.0.0-rc5, coriander at least recognizes my camera (Apple=20
>> iSight) and can talk to it enough to start up iso transmission, but as=20
>> soon as I hit receive, coriander silently exits. The latest cvs=20
>> coriander and svn libdc1394 result in an immediate segfault when I start=
=20
>> up coriander. :\
>>
>=20
> Both coriander and libdc1394 have been undergoing heavy development over
> the last few weeks.  Based on both of your tests, clearly there is work
> to be done to bring them back to stability.

Interesting development model... Heavy development after several release
candidates? :)

> If you are getting segfaults, backtraces would be greatly appreciated.

I'll get one together sometime today. Guess its time I join up w/the
libdc1394 and coriander mailing lists...

> Also, you may not know this, but libdc1394 will always compile in "old
> stack" mode by default.

Yeah, knew that, built for juju, still crashed and burned. :(

...hey neat, I actually got it working w/svn trunk libdc1394 and cvs
head coriander on an x86 box w/the unibrain fire-i and an ohci 1.1 TI
TSB41AB2 controller (onboard a soundblaster audigy). I'll have to grab
the segfault tonight off the x86_64 box I was testing on at home
yesterday. Now to see if any other cards (particularly ohci 1.0) work in
this box...

--=20
Jarod Wilson
jwilson@redhat.com



--------------enigAA72709E2C8E2F8E8B9DBCBC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHVty1tO+bni+75QMRAlucAJ9a981BVLLbu6upuAoFaqZrcYkfZACeOMQh
7n7aFTad9AjSZaGvvTTm0kE=
=CXQ+
-----END PGP SIGNATURE-----

--------------enigAA72709E2C8E2F8E8B9DBCBC--



