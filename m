From: Martin Waitz <tali@admingilde.org>
Subject: Re: [PATCH] fix use-after-free in sbp2.c
Message-ID: <20031203085000.GC1117@admingilde.org>
References: <20031201210212.GA2184@admingilde.org> <20031202233125.GP19051@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="H8ygTp4AXg6deix2"
Content-Disposition: inline
In-Reply-To: <20031202233125.GP19051@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  3 00:51:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

--H8ygTp4AXg6deix2
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

hi :)

On Tue, Dec 02, 2003 at 06:31:25PM -0500, Ben Collins wrote:
> Could you test what's in our repo first?
will do next time ;)

> We've already fixed this, but it was done in a way different way than
> you did (we got rid of the semaphore).
well thats even better

your code is much cleaner,
i just wanted to make it work with minimal changes as
i didn't knew it was already fixed.

thanks for the great 1394 work! :)

--=20
CU,		  / Friedrich-Alexander University Erlangen, Germany
Martin Waitz	//  Department of Computer Science 3       _________
______________/// - - - - - - - - - - - - - - - - - - - - ///
dies ist eine manuell generierte mail, sie beinhaltet    //
tippfehler und ist auch ohne grossbuchstaben gueltig.   /

--H8ygTp4AXg6deix2
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.1 (GNU/Linux)

iD8DBQE/zaO3j/Eaxd/oD7IRAhmNAJ0WYny1SiJl/Vo+lhMxObChrF+PJACfZeTU
4qJDkLXkT8YRnKGTQKOLCds=
=meSe
-----END PGP SIGNATURE-----

--H8ygTp4AXg6deix2--



