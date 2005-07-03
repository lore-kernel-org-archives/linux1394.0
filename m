Message-ID: <42C84478.2020302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Firewire/SBP2 and the -mm tree
References: <20050701044018.281b1ebd.akpm@osdl.org> <200507020005.04947.rjw@sisk.pl> <20050702031955.GC28251@ime.usp.br> <42C664CE.9020009@s5r6.in-berlin.de> <20050703053304.GA815@ime.usp.br> <20050703180455.GA1947@ime.usp.br>
In-Reply-To: <20050703180455.GA1947@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul  3 13:05:07 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Rog=E9rio_Brito?= <rbrito@ime.usp.br>, Andrew Morton <akpm@osdl.org>

Rog=E9rio Brito wrote:
> With 2.6.13-rc1-mm1, it works if I patch sbp2.[ch] *and* pass the
> disable_irm parameter. If I don't pass the parameter, I get the same
> strange behaviour as I did before.

Thanks for the systematic tests.

> I have not yet tested with a vanilla 2.6.13-rc1-mm1 (i.e., without patchi=
ng
> sbp2.[ch]) and with disable_irm=3D1. I can test this, if desired or any o=
ther
> thing that you may want me to test.

We need to get it working without disable_irm. I hope to have some spare=20
time sooner or later to look closer into it. I would get back to you if=20
I come up with patches to try out or if somebody else proposes a fix.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D ---=3D=3D
http://arcgraph.de/sr/



