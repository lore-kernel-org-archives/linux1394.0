From: Ben Collins <bcollins@debian.org>
Subject: Re: Firewire/SBP2 and the -mm tree (was: Re: 2.6.13-rc1-mm1)
Message-ID: <20050702133908.GB9300@phunnypharm.org>
References: <20050701044018.281b1ebd.akpm@osdl.org> <200507020005.04947.rjw@sisk.pl> <20050702031955.GC28251@ime.usp.br>
Mime-Version: 1.0
In-Reply-To: <20050702031955.GC28251@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  2 07:36:23 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Hoping that will occur this weekend.

On Sat, Jul 02, 2005 at 12:19:55AM -0300, Rog?rio Brito wrote:
> Hi, Andrew.
>=20
> On Friday, 1 of July 2005 13:40, Andrew Morton wrote:
> > ftp://ftp.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.13-rc=
1/2.6.13-rc1-mm1/
>=20
> Please, correct me if I am wrong, but this doesn't seem to include any
> fixes for the SBP2 problems that I was seeing, right?
>=20
> I generated a patch from Linus's 2.6.13-rc1 against the trunk of
> linux1394.org's tree containing (as Ben Collins suggested), just the
> differences on sbp2.[ch] and it applied without any problems (no skips, no
> rejects, no nothing) in -rc1-mm1.
>=20
> I have not tested -rc1-mm1 without the patch, but assuming that all other
> things are equal regarding it, I need this patch for using Firewire on my
> computer.
>=20
> Is there any estimated possibility of including an update from the
> linux1394 team in future versions of -mm or, even better, pushing them to
> Linus's tree?
>=20
>=20
> Thank you very much, Rog?rio.
>=20
> --=20
> Rog?rio Brito : rbrito@ime.usp.br : http://www.ime.usp.br/~rbrito
> Homepage of the algorithms package : http://algorithms.berlios.de
> Homepage on freshmeat:  http://freshmeat.net/projects/algorithms/
>=20
>=20
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_idt77&alloc_id=16492&op=3Dclick
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

--=20
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



