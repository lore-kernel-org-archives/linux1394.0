From: Chris Ruvolo <chris+lkml@ruvolo.net>
Subject: Re: Firewire
Message-ID: <20030724234837.GC23196@ruvolo.net>
References: <3F1FE06A.5030305@rogers.com> <20030724223522.GA23196@ruvolo.net> <20030724223615.GN1512@phunnypharm.org> <20030724230928.GB23196@ruvolo.net> <20030724231421.GQ1512@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="i7F3eY7HS/tUJxUd"
Content-Disposition: inline
In-Reply-To: <20030724231421.GQ1512@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 24 16:50:49 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: gaxt <gaxt@rogers.com>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

--i7F3eY7HS/tUJxUd
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thu, Jul 24, 2003 at 07:14:21PM -0400, Ben Collins wrote:
> I've seen this before, but I can never reproduce it. Not with i386, nor
> with sparc64, and not running 2.4 or 2.6. I know what is happening
> though. The response packet is getting processed before the status
> packet (IOW, the ack for your request is getting back after the actual
> response to your request).
>=20
> Not sure how that is possible, but I suspect it's just a bit of logic
> that needs to be applied, or queue the replies waiting for the ack.

That is very odd, considering it works under 2.4.  Is it possible the
pending_packets list isn't being updated?  Would the verbose debug option
help?

Thanks for looking into this.
-Chris

--i7F3eY7HS/tUJxUd
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.6 (GNU/Linux)
Comment: For info see http://www.gnupg.org

iD8DBQE/IHBVKO6EG1hc77ERAnojAKDD2swqDRleTa6GH0Wk8xYSQ6YNiACgubWa
EViVQzFru7TbcytnRLlXeqo=
=EvQq
-----END PGP SIGNATURE-----

--i7F3eY7HS/tUJxUd--



