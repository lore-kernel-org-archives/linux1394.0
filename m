From: =?iso-8859-1?Q?Rog=E9rio?= Brito <rbrito@ime.usp.br>
Subject: Re: Firewire/SBP2 and the -mm tree
Message-ID: <20050704200544.GA28900@ime.usp.br>
References: <20050701044018.281b1ebd.akpm@osdl.org> <200507020005.04947.rjw@sisk.pl> <20050702031955.GC28251@ime.usp.br> <42C664CE.9020009@s5r6.in-berlin.de> <20050703053304.GA815@ime.usp.br> <20050703180455.GA1947@ime.usp.br> <42C84478.2020302@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42C84478.2020302@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  4 13:07:15 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>

On Jul 03 2005, Stefan Richter wrote:
> Rog=E9rio Brito wrote:
> >With 2.6.13-rc1-mm1, it works if I patch sbp2.[ch] *and* pass the
> >disable_irm parameter. If I don't pass the parameter, I get the same
> >strange behaviour as I did before.
>=20
> Thanks for the systematic tests.

You're welcome. If I can be of any help, then please let me know.

> >I have not yet tested with a vanilla 2.6.13-rc1-mm1 (i.e., without
> >patching sbp2.[ch]) and with disable_irm=3D1. I can test this, if desired
> >or any other thing that you may want me to test.
>=20
> We need to get it working without disable_irm.

There seems to be an undesired side-effect when I use disable_irm: my PS/2
mouse stops working in X. :-( I have not paid attention to any changes in
the dmesg output, but I didn't notice anything different from a regular
boot.  I can test it more as soon as I have some spare time.

> I hope to have some spare time sooner or later to look closer into it. I
> would get back to you if I come up with patches to try out or if somebody
> else proposes a fix.

I am, then, awaiting for any feedback from you or other linux1394 person.


Thank you, Rog=E9rio.

--=20
Rog=E9rio Brito : rbrito@ime.usp.br : http://www.ime.usp.br/~rbrito
Homepage of the algorithms package : http://algorithms.berlios.de
Homepage on freshmeat:  http://freshmeat.net/projects/algorithms/



