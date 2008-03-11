Date: Tue, 11 Mar 2008 15:07:53 +1100
From: Stephen Rothwell <sfr@canb.auug.org.au>
Subject: Re: linux-next: semaphore tree merge conflicts
Message-Id: <20080311150753.bca0e7e0.sfr@canb.auug.org.au>
In-Reply-To: <20080311031827.GA21482@parisc-linux.org>
References: <20080311140231.e69c631b.sfr@canb.auug.org.au>
	<20080311031827.GA21482@parisc-linux.org>
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg="PGP-SHA1";
	boundary="Signature=_Tue__11_Mar_2008_15_07_53_+1100_CofQOtE6UnuVDWPe"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Wilcox <matthew@wil.cx>
Cc: linux-next@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

--Signature=_Tue__11_Mar_2008_15_07_53_+1100_CofQOtE6UnuVDWPe
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi Willy,

On Mon, 10 Mar 2008 21:18:27 -0600 Matthew Wilcox <matthew@wil.cx> wrot=
e:
>
> On Tue, Mar 11, 2008 at 02:02:31PM +1100, Stephen Rothwell wrote:
> > Hi Willy,
> >=20
> > The semaphore tree today conflicts with drivers/firewire/fw-device.c
> > where the ieee1394 next tree has removed an include of linux/rwsem.h and
> > added linux/string.h.  I can cope with this one for now.
> >=20
> > (I actually left linux/rwsem.h in today by accident)
>=20
> Unless they're deleting this line:
>=20
> static DECLARE_RWSEM(idr_rwsem);

Which they do.  However they add

DECLARE_RWSEM(fw_device_rwsem);

> that would be a bug on their part.

So, I guess it is still a bug.

> Since I don't touch the rwsem include, it looks like this is purely a
> textual conflict.

It is.

> I'm wondering about leaving out the asm/semaphore.h -> linux/semaphore.h
> patch for the -next tree.  Leaving the transition to be more gradual
> would certainly make your life easier.

These are not hard to fix up if you want to leave them.  I am OK either
way.

--=20
Cheers,
Stephen Rothwell                    sfr@canb.auug.org.au
http://www.canb.auug.org.au/~sfr/

--Signature=_Tue__11_Mar_2008_15_07_53_+1100_CofQOtE6UnuVDWPe
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFH1gWdTgG2atn1QN8RAvj6AKCBtHoqtUApjwKZHkNSRnjpCSiMXQCgmSxE
X6p5sLGdYWeph8DNrelSNPs=
=Sadb
-----END PGP SIGNATURE-----

--Signature=_Tue__11_Mar_2008_15_07_53_+1100_CofQOtE6UnuVDWPe--



