From: =?iso-8859-1?Q?Rog=E9rio?= Brito <rbrito@ime.usp.br>
Subject: Re: Firewire/SBP2 and the -mm tree
Message-ID: <20050703180455.GA1947@ime.usp.br>
References: <20050701044018.281b1ebd.akpm@osdl.org> <200507020005.04947.rjw@sisk.pl> <20050702031955.GC28251@ime.usp.br> <42C664CE.9020009@s5r6.in-berlin.de> <20050703053304.GA815@ime.usp.br>
Mime-Version: 1.0
In-Reply-To: <20050703053304.GA815@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul  3 11:07:36 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>

Hi, All.

This is just an update on my earlier e-mail.

On Jul 03 2005, Rog=E9rio Brito wrote:
> On Jul 02 2005, Stefan Richter wrote:
> > I have a question: Do you need _both_ the sbp2 back-out and ieee1394's
> > disable_irm parameter, or only one of them?
>=20
> But with the recently released 2.6.13-rc1-mm1, patching the sbp2.[ch]
> files isn't sufficient anymore (i.e., I get results similar to what I had
> when I first started this thread).

With 2.6.13-rc1-mm1, it works if I patch sbp2.[ch] *and* pass the
disable_irm parameter. If I don't pass the parameter, I get the same
strange behaviour as I did before.

I have not yet tested with a vanilla 2.6.13-rc1-mm1 (i.e., without patching
sbp2.[ch]) and with disable_irm=3D1. I can test this, if desired or any oth=
er
thing that you may want me to test.


Thanks, Rog=E9rio Brito.

--=20
Rog=E9rio Brito : rbrito@ime.usp.br : http://www.ime.usp.br/~rbrito
Homepage of the algorithms package : http://algorithms.berlios.de
Homepage on freshmeat:  http://freshmeat.net/projects/algorithms/



