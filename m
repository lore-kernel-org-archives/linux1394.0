From: Chris Ruvolo <chris+lkml@ruvolo.net>
Subject: Re: Firewire
Message-ID: <20030725161421.GL23196@ruvolo.net>
References: <20030725012723.GF23196@ruvolo.net> <20030725012908.GT1512@phunnypharm.org> <1059103424.24427.108.camel@daedalus.samhome.net> <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <20030725142907.GI23196@ruvolo.net> <20030725142926.GD1512@phunnypharm.org> <20030725155355.GJ23196@ruvolo.net> <20030725154715.GH1512@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="3xQkynibq3FKlJyM"
Content-Disposition: inline
In-Reply-To: <20030725154715.GH1512@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 09:16:11 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Sam Bromley <sbromley@cogeco.ca>, Torrey Hoffman <thoffman@arnor.net>, gaxt <gaxt@rogers.com>, Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

--3xQkynibq3FKlJyM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Jul 25, 2003 at 11:47:15AM -0400, Ben Collins wrote:
> That's exactly what it looked like, and the info is exactly what I
> thought would be produced. Could you tell me the value for HZ on your
> system? Also try the patch I sent just prior to this email.

Its an x86, and I didn't do anything to change the default.. so I believe
its HZ=1000 (at least, thats what include/asm/param.h says).

> Thanks, your testing is very helpful.

Thanks for taking the time to go through this.

-Chris

--3xQkynibq3FKlJyM
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.6 (GNU/Linux)
Comment: For info see http://www.gnupg.org

iD8DBQE/IVddKO6EG1hc77ERAnf9AKCjtRgAH2SgWb0GruJIePs0GJ/eYQCghFcS
NoPM98P6J7ufV9OjjsNMC9w=
=2YQV
-----END PGP SIGNATURE-----

--3xQkynibq3FKlJyM--



