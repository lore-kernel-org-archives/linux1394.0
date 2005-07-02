Message-ID: <42C664CE.9020009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Firewire/SBP2 and the -mm tree
References: <20050701044018.281b1ebd.akpm@osdl.org> <200507020005.04947.rjw@sisk.pl> <20050702031955.GC28251@ime.usp.br>
In-Reply-To: <20050702031955.GC28251@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  2 02:58:41 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Rog=E9rio_Brito?= <rbrito@ime.usp.br>, Andrew Morton <akpm@osdl.org>

Rog=E9rio Brito wrote:
> Is there any estimated possibility of including an update from the
> linux1394 team in future versions of -mm or, even better, pushing them to
> Linus's tree?

That is what usually happens. But the sbp2 related diffs between 2.6.13=20
and linux1394 are not an update by linux1394 but rather a rewrite by the=20
scsi folk. Unfortunately, that rewrite was not tested by the linux1394=20
team. (And was therefore not checked in at svn.linux1394.org. Lack of=20
manpower was one factor.) So, applying the sbp2 portion of your diff is=20
a back-out, not an update.

I have a question: Do you need _both_ the sbp2 back-out and ieee1394's=20
disable_irm parameter, or only one of them?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D ---=3D-
http://arcgraph.de/sr/



