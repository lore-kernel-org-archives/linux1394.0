Date: Thu, 4 Jul 2013 14:38:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Coriander setup problems
Message-ID: <20130704143803.7155c24d@stein>
In-Reply-To: <loom.20130703T215930-181@post.gmane.org>
References: <41D30F5A.2090002@adelphia.net> <41D311F4.1070505@adelphia.net>
	<loom.20130703T215930-181@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Caleb J. Howard" <caleb@howlor.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jul 03 Caleb J. Howard wrote:
> Caleb J. Howard <calebh <at> adelphia.net> writes:
> > Just as a followup with more  information, dvgrab is also working=20
> > appropriately.
> >=20
> > Also, I am  now, officially, working on this night and day to  get my=20
> > project ready in three weeks.  Any help  will be greatly appreciated.=
=20=20
> > Any help *today* will be met with a happy dance, and deep and lasting=20
> > gratitude.
> >=20
> > Thanks!
>=20
> Ha!  Had the same problem a decade later - trying to get my (now old) min=
iDV=20
> tapes read onto HD before firewire is completely obsolete.  Went googling=
=20
> for a solution, and find myself now having a conversation with my decade-
> younger self.
>=20
> Well, happy dances all around, then!  :-)

Did this uncanny experience leave you merely with a sense of d=C3=A9j=C3=A0=
 vu, or
with an actual solution to whatever current problem you have had?

Regarding the subject line:  Coriander only operates DCAM cameras (alias
IIDC cameras), not DV camcorders or other DV devices.  The most robust
solution for DV import is perhaps dvgrab.  In some cases in which dvgrab
does not already work right away like desired, explore the various
command line options.

Regarding old DV equipment:  Some old DV devices need kernel 3.0.25 or
newer and libraw1394 2.0.8 or newer.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D=3D --=3D--
http://arcgraph.de/sr/



