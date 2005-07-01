From: =?iso-8859-1?Q?Rog=E9rio?= Brito <rbrito@ime.usp.br>
Subject: Re: Firewire/SBP2 and the -mm tree (was: Re: 2.6.13-rc1-mm1)
Message-ID: <20050702043435.GA4879@ime.usp.br>
References: <20050701044018.281b1ebd.akpm@osdl.org> <200507020005.04947.rjw@sisk.pl> <20050702031955.GC28251@ime.usp.br>
Mime-Version: 1.0
In-Reply-To: <20050702031955.GC28251@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  1 21:36:00 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Jul 02 2005, Rog=E9rio Brito wrote:
> I have not tested -rc1-mm1 without the patch, but assuming that all other
> things are equal regarding it, I need this patch for using Firewire on my
> computer.

Now, I have tested the -rc1-mm1 and things got worse: it doesn't matter if
I use plain -rc1-mm1 or if I modify sbp2.[ch]. The result is that I can't
see my Firewire drive.

Going to 2.6.13-rc1 with the modification to sbp2.[ch] seems to make the
drive work fine (that's what I am using in this exact moment).


Thanks, Rog=E9rio Brito.

--=20
Rog=E9rio Brito : rbrito@ime.usp.br : http://www.ime.usp.br/~rbrito
Homepage of the algorithms package : http://algorithms.berlios.de
Homepage on freshmeat:  http://freshmeat.net/projects/algorithms/



