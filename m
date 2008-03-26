Subject: Re: [PATCH] [libraw1394] Check for EINTR in loop_iterate
From: Jonas Bonn <jonas@southpole.se>
In-Reply-To: <27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
References: <47EA5BA2.9020704@southpole.se>
	<27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-/1tUKngJmF6bcowKBowC"
Date: Wed, 26 Mar 2008 19:59:28 +0100
Message-Id: <1206557968.20057.27.camel@satguru>
Mime-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

--=-/1tUKngJmF6bcowKBowC
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2008-03-26 at 10:17 -0700, Dan Dennedy wrote:
> hmm
>=20
> On Wed, Mar 26, 2008 at 7:20 AM, Jonas Bonn <jonas@southpole.se> wrote:
> > The following concerns libraw1394:
> >
> >  The function raw1394_loop_iterate should check for EINTR if the read
> >  primitive returns -1.  Failing to do so can cause things to get out of
> >  sync as the req.tag will be returned on a subsequent call, AFTER the
> >  memory it references has been recycled.
>=20
> I am not yet denying it, but I am wondering why that problem has gone
> undetected for literally years. Did something change in kernel to
> allow this to happen? What kernel version(s) are you seeing this on?
>=20

I've seen it on 2.6.22, 2.6.24, and 2.6.25-rc4... but it should be
reproducible on any kernel as it really isn't kernel related at all.

I believe this has gone undetected so long for several reasons:

i)  It's very deep down in a low-level library... we use libraw1394
through libdc1394.  We saw this bug over a year ago, and it took until
now to work our way down through our own code, through libdc1394, and
finally through libraw1394 itself to get to the bottom of it.

ii)  Difficult to reproduce... a signal has to arrive while blocked on
that particular read.  I imagine most programs wouldn't see any signals
like this at all.  Since it occurs so rarely, it becomes more difficult
to pinpoint the source of the error, especially when it is buried so
deep in an external library.

Normal usage patterns of our own program generated a segfault once a
month.  It was only in the last week that I managed to find a pattern
that made the bug more visible.

> >  Error sequence example:
> >
> >  raw1394_read:
> >         declares raw1394_reqhandle "rh" locally
> >         raw1394_read_start is called, rh is stored in "tag"
> >  raw1394_loop_iterate:
> >         read is interrupted, e.g. by SIGCHLD
> >         returns
> >  raw1394_read:
> >         returns, thus freeing "rh"
>=20
> Do you have a simple program that can reproduce the problem?

Unfortunately, I do not have a "simple" program to reproduce it.  In
essence, though, it should be quite simple to put one together.

pid =3D <fork another process that runs for a while>
kill(pid, SIGKILL);
<now do a bunch of raw1394_read's>

If SIGCHLD comes back while the raw1394_read's are blocking on "read" in
loop_iterate, then you've hit the problem.  Important to remember is
that the raw1394_read that is interrupted with the EINTR is not the one
that will segfault, but it's the next one that will.

>=20
> >  On subsequent read, raw1394_loop_iterate will get the previous "rh" in
> >  req.tag; as this reqhandle is no longer valid, bad things may happen (I
> >  was seeing a segfault).
> >
> >  The attached patch rectifies this and works for me.
>=20
> One thing that worries me about the patch is the potential for a tight
> busy loop on repeated returns of EINTR. Do you agree that it is a
> valid concern?
>=20

I do not think you have much choice given the manner in which
raw1394_read is written.  Data is allocated on the stack, and a pointer
to it is passed in as the "tag" to the bus request.  You cannot return
from raw1394_read until that pointer comes back and has been handled.
If there is no EINTR, then there is never any problem; however, if you
are interrupted, you cannot just return from raw1394_read because that
pointer (req.tag) is coming back later and then it's invalid.

As far as the risk for a tight busy loop holding things up goes I would
say:
i)  It seems unlikely to be interrupted on read more than once, or at
most a few times
ii)  This is a synchronous API anyway... it takes the time it takes.  If
something keeps interrupting so that the read never finishes then no
other useful work is going to get done anyway.

/Jonas

--=-/1tUKngJmF6bcowKBowC
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBH6p0Q70gcjN2673MRAhRkAJ9w7ttp7gK61wZn3QTMnYkj0Jzi5gCgingX
+BzF4T2/FLAAjECpEjwS/l4=
=DQvT
-----END PGP SIGNATURE-----

--=-/1tUKngJmF6bcowKBowC--




