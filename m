From: =?iso-8859-1?Q?Rog=E9rio?= Brito <rbrito@ime.usp.br>
Subject: Re: Problems with Firewire and -mm kernels (was: Re: 2.6.12-mm2)
Message-ID: <20050628022236.GB3921@ime.usp.br>
References: <20050626040329.3849cf68.akpm@osdl.org> <42BE99C3.9080307@trex.wsi.edu.pl> <20050627025059.GC10920@ime.usp.br> <20050627164540.7ded07fc.akpm@osdl.org> <20050628010052.GA3947@ime.usp.br>
Mime-Version: 1.0
In-Reply-To: <20050628010052.GA3947@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 27 19:23:23 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Hi, Andrew.

On Jun 27 2005, Rog=E9rio Brito wrote:
> Ok, I put them both on <http://www.ime.usp.br/~rbrito/bug/>.
(...)
> P.S.: I just noticed right now that the patch listed above changes only
> arch/i386/pci/acpi.c, but I am not using ACPI. Well, I will proceed anywa=
y.

Well, as I felt before, backing out the patch didn't work. I posted the
dmesg of the new compilation on the page above like I did before.

Is there any other patch that I should try to revert?


Thanks, Rog=E9rio.

--=20
Rog=E9rio Brito : rbrito@ime.usp.br : http://www.ime.usp.br/~rbrito
Homepage of the algorithms package : http://algorithms.berlios.de
Homepage on freshmeat:  http://freshmeat.net/projects/algorithms/



