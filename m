From: Chris Ruvolo <chris+lkml@ruvolo.net>
Subject: Re: Firewire
Message-ID: <20030725181303.GO23196@ruvolo.net>
References: <1059103424.24427.108.camel@daedalus.samhome.net> <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <20030725142907.GI23196@ruvolo.net> <20030725142926.GD1512@phunnypharm.org> <20030725154009.GF1512@phunnypharm.org> <20030725160706.GK23196@ruvolo.net> <20030725161803.GJ1512@phunnypharm.org> <1059155483.2525.16.camel@torrey.et.myrio.com>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="mvuFargmsA+C2jC8"
Content-Disposition: inline
In-Reply-To: <1059155483.2525.16.camel@torrey.et.myrio.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 11:15:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Torrey Hoffman <thoffman@arnor.net>
Cc: Ben Collins <bcollins@debian.org>, Sam Bromley <sbromley@cogeco.ca>, gaxt <gaxt@rogers.com>, Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

--mvuFargmsA+C2jC8
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Fri, Jul 25, 2003 at 10:51:24AM -0700, Torrey Hoffman wrote:
> So, I applied Ben's last patch, added an extra debug line to print
> jiffies, expire, and packet->sendtime in abort_timedouts, and enabled
> the "excessive debugging output" config option.=20

> 02:0b.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Contr=
oller (rev 46)

Seems that you and I have the same 1394 chipset.  I'm curious to see the=20
output from a "lspci -v -s02:0b.0".

-Chris

00:0b.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Control=
ler (rev 46) (prog-if 10 [OHCI])
        Subsystem: VIA Technologies, Inc. IEEE 1394 Host Controller
        Flags: bus master, medium devsel, latency 32, IRQ 10
        Memory at db001000 (32-bit, non-prefetchable) [size=3D2K]
        I/O ports at e800 [size=3D128]
        Capabilities: [50] Power Management version 2


--mvuFargmsA+C2jC8
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.6 (GNU/Linux)
Comment: For info see http://www.gnupg.org

iD8DBQE/IXMuKO6EG1hc77ERAoyEAJ9mU+qbcWo57L8GR5YWS68mXKb37ACfRhux
+kEMHKXudLI2h5J5UkkPCeY=
=fGE+
-----END PGP SIGNATURE-----

--mvuFargmsA+C2jC8--



