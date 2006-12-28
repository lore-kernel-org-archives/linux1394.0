Message-ID: <45940802.5000908@s5r6.in-berlin.de>
Date: Thu, 28 Dec 2006 19:08:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
In-Reply-To: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-user@lists.sourceforge.net

Kristian H=F8gsberg wrote on 2006-12-05:
> I meant to Cc linux1394-devel and linux1394-user on this announcement,
> but it slipped my mind:
>=20
>   http://lkml.org/lkml/2006/12/5/7
>=20
> It's a new, small firewire stack, written with focus on simplicity and
> correctness.

Those who want to build Kristian's drivers in a standalone source
directory or want to get Kristian's very latest sources can get them
from his repository at
  - http://gitweb.freedesktop.org/?p=3Dusers/krh/juju.git

The drivers can also be obtained as in-tree sources from
  - http://kernel.org/pub/linux/kernel/people/akpm/patches/2.6/
    (2.6.20-rc2-mm1 or later)
  - http://kernel.org/git/?p=3Dlinux/kernel/git/ieee1394/linux1394-2.6.git
    (only in the master branch, currently based on 2.6.20-rc1)
  - http://me.in-berlin.de/~s5r6/linux1394/updates/
    (as plain patch or as quilt trees against 2.6.18.6 or later, 2.6.19
    or later, or 2.6.20-rc2 or later)

Note, my patchkits for 2.6.18.y and 2.6.19 are minimally different from
Kristian's canonical sources due to small kernel-internal API changes.
So far I did only a quick run-time test on Linux 2.6.19. The other
patchkits on my site and linux1394-2.6.git are only compile-tested.

If you have a recent version of modprobe installed, you can build the
mainline ieee1394 drivers and Kristian's new firewire drivers together
and blacklist either his or the old drivers in /etc/modprobe.conf or
/etc/modprobe.d/${file-name-of-your-choice} as shown in
http://gitweb.freedesktop.org/?p=3Dusers/krh/juju.git;a=3Dblob_plain;f=3Dbl=
acklist-linux1394


For users of git or git-based SCMs:

How to clone Kristian's repo:
$ git clone git://people.freedesktop.org/~krh/juju.git juju

How to clone the Linux1394 repo:
$ git clone
git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
linux1394

You shouldn't use the Linux1394 repo directly though. Instead, clone
Linus' tree or any Linus based tree and pull deltas from
linux1394-2.6.git against Linus' latest pre-release into a working
branch. For example:
$ git clone
git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux-2.6.git
linux-2.6
$ cd linux-2.6/
$ git branch linux1394
$ git fetch
git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
+master:linux1394
$ git branch test master
$ git checkout test
$ git pull . linux1394
The branch "test" then contains the latest from Linus' master branch and
from linux1394-2.6.git's master branch. The refspec of the latter is
prepended with a + in the fetch command to account for occasional
rebasing of the linux1394 repo. (I try to avoid rebasing this repo but
it may happen.)


Users of quilt read http://me.in-berlin.de/~s5r6/linux1394/updates/.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D=3D=3D--
http://arcgraph.de/sr/



