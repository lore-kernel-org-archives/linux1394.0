Message-ID: <4A7BDEB7.5030702@s5r6.in-berlin.de>
Date: Fri, 07 Aug 2009 09:58:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Exports in the JuJu stack
References: <E3D30CC4-F39D-4193-AA3F-7DBFE6E19D51@mhlabs.com>
	<4A7BD5E2.4050709@s5r6.in-berlin.de>
	<220A655B-8047-47E1-B61B-C533145C925A@mhlabs.com>
In-Reply-To: <220A655B-8047-47E1-B61B-C533145C925A@mhlabs.com>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> where should I be getting the sources from to be up-to-date=20
> with what is going on in firewire (still trying to get my bearings...)?

Good question; we need to add the answer to the 1394 wiki.

You can use the mainline, either Linus' tarball releases or his git tree.

Or you can pull from the 1394 driver development repository at
git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git=20
or=20
http://www.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git=20
(gitweb:=20
http://git.kernel.org/?p=3Dlinux/kernel/git/ieee1394/linux1394-2.6.git).=20
At the moment, this git tree is based on 2.6.29 (can be pulled into=20
trees with newer stuff too, including into Linus' latest) and is merely=20
a single commit ahead of the 1394 drivers in Linus' tree.

Furthermore, I maintain backport=B9 patches as tarballs and quilt series=20
which closely follow linux1394-2.6.git and are based on different bases;=20
at the moment 2.6.29.y, 2.6.30, 2.6.31-rc:=20
http://user.in-berlin.de/~s5r6/linux1394/updates/

=B9) Well, due to time constraints and lack of belief in running old=20
kernels I keep my backporting efforts to a minimum; I don't backport to=20
kernels which differ noticeably in relevant APIs.  So these backports=20
are mostly just collections of all 1394 patches that are almost=20
unmodified relative to their mainline counterparts.

> I'm going to be adding stuff for our work; I don't know if it will be=20
> interesting to other folks, but I suspect it might be -- it would be=20
> good to be doing work that at least could be merged...

I agree.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- --=3D=3D=3D
http://arcgraph.de/sr/



