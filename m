Message-ID: <4743544A.6040209@redhat.com>
Date: Tue, 20 Nov 2007 16:40:26 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>	 <4743400D.2060508@s5r6.in-berlin.de>
	<1195591135.23387.26.camel@aries.csail.mit.edu>
In-Reply-To: <1195591135.23387.26.camel@aries.csail.mit.edu>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig91CA064EA46DD633F6B7D477"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig91CA064EA46DD633F6B7D477
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

David Moore wrote:
> On Tue, 2007-11-20 at 21:14 +0100, Stefan Richter wrote:
>>> but its still a lot better than nothing, eh?
>> Needless to say, as long as the new stack drops packets on systems where
>> the old stack doesn't, or even if there will merely remain a
>> considerably higher CPU load than with the old stack, it is not a
>> feasible replacement for the old stack.  Also, if it takes us too long
>> to resolve this, we will eventually be asked what's up with having two
>> IEEE 1394 stacks in the kernel for so long, one stagnating and the other
>> partially unusable, and both clearly undermaintained.
>=20
> I haven't tried the patch yet, but upon inspection, it looks like the
> reason that it might perform worse than the old stack is that it uses a
> kmalloc() and memcpy() for every ISO packet received (only with OHCI
> 1.0), whereas the old stack didn't need this.

Correct.

> I presume (but I'm not certain) the reason for the extra kmalloc and
> memcpy is so that the userspace API can be kept identical to the
> dual-buffer API already in use for Juju.  Although the extra memcpy is
> not necessary when using dual-buffer in OHCI 1.1, the extra memcpy is
> necessary to emulate that capability on OHCI 1.0.

Also correct.

> This would probably
> be true even if buffer-fill was used instead of packet-per-buffer.  Is
> that right?

More or less. Could be a combination of memcpy and memmov (copy header
out of the buffer, slide the payload forward, rinse and repeat).

> I'm not sure what the bottleneck is, but if it was the kmalloc, it could
> be alleviated by using a buffer pool rather than using kmalloc for every
> buffer.  The memcpy might not be a serious performance issue.
>=20
> Either way, I suppose the true question is:  Is it possible to achieve a
> zero-copy iso implementation on juju with the current userspace API?

In theory, yes. At least, Kristian suggested a way we might do it, and
I've started on some code. Basically, the queue function would set up
two descriptors instead of one, the first being an INPUT_MORE w/enough
buffer for the headers, the second an INPUT_LAST with space for the
payload, DMA'ing straight into the userspace buffer. I don't have
anything functional just yet though, I've mostly been trying to figure
out why I'm seeing the video corruption with this current implementation
(but coming up blank).

Of course, it could well simply be that we aren't delivering the data
out to userspace fast enough, and implementing the above would remedy
the ghosts I'm chasing... :)

> If the answer is no, I presume the choices are: 1) change the API or 2)
> accept slightly lower performance with OHCI 1.0 under Juju than with the
> old stack.
>=20
> Is that a fair assessment?

I believe so. The performance with the initial patch isn't completely
unusable either (less than 30% cpu usage on a rather slothful Via C3 @
1GHz, barely noticeable on a modern Intel system), though I've not
directly compared with the old stack.

> By the way, I'm willing to do some testing with IIDC cameras since I
> have a few.  I'll have to track down some OHCI 1.0 hardware first
> though...

Cool. I've got an iidc camera around here too (apple isight), but
haven't got around to getting something like coriander installed to talk
to it.

--=20
Jarod Wilson
jwilson@redhat.com



--------------enig91CA064EA46DD633F6B7D477
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHQ1RPtO+bni+75QMRAiRjAJ45DK88dFjc6OMpsjMWzyFTGo98AACfbSmu
unEmp19sCKCEzEpugPT+xtM=
=IkM4
-----END PGP SIGNATURE-----

--------------enig91CA064EA46DD633F6B7D477--



