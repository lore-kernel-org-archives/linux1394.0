Date: Tue, 17 Apr 2012 22:15:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120417221519.3c80385d@stein>
In-Reply-To: <4F8D8AFC.2060904@free-h.org>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Anael <anael@free-h.org>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, George <ayan.george@canonical.com>, Ayan

On Apr 17 Anael wrote:
> Le 10/04/2012 22:25, Stefan Richter a =C3=A9crit :
> > On Apr 10 Stefan Richter wrote:
> >> I started to clone git://kernel.ubuntu.com/ubuntu/ubuntu-precise.git j=
ust now
> >> and will check myself whether the patch applies that way.  I wrote the=
 patch
> >> against Linus 3.4-rc1.  According to what I see in the Ubuntu gitweb, =
I should
> >> make sure that the patch applies to a 3.2.y series kernel...
> > Okay, that didn't work right away.  Unless Ming Lei already has a kernel
> > image, I will set up something tomorrow which you can pull cleanly into=
 the
> > ubuntu-precise.git tree, if this is the tree from which you want to bui=
ld.
>=20
> Hi Stefan,
>=20
> I haven't get update about the patch / kernel.
> Is it a mail problem, or just a lake of time ? ;-)

It's just sheer laziness.

Now that you reminded me, I finally put a small v3.2 based git branch
together which can be pulled on top of current
git://kernel.ubuntu.com/ubuntu/ubuntu-precise.git master.

In your clone of ubuntu-precise.git, you can now do something like

  git checkout -b o2micro master

This switches to a new branch called "o2micro", so that the master
branch won't be altered by the next steps.

  git pull git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394=
.git o2micro

This should result in output like this:

>From git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394
 * branch            o2micro    -> FETCH_HEAD
Auto-merging drivers/firewire/ohci.c
Merge made by the 'recursive' strategy.
 drivers/firewire/core-card.c        |    8 +-
 drivers/firewire/core-cdev.c        |    4 +-
 drivers/firewire/core-iso.c         |    4 +-
 drivers/firewire/core-transaction.c |   26 +-
 drivers/firewire/core.h             |    6 +-
 drivers/firewire/net.c              |    4 +-
 drivers/firewire/ohci.c             |  638 ++++++++++++++++++++++++-------=
----
 drivers/firewire/ohci.h             |   47 ++--
 include/linux/firewire.h            |    2 +-
 9 files changed, 487 insertions(+), 252 deletions(-)

If you then run "gitk", it should show you that you have six new
commits since master.  Or you can also list them with git:

  git shortlog master..

Anael (1):
      Merge branch 'o2micro' of git://git.kernel.org/.../ieee1394/linux1394=
 into o2micro

Clemens Ladisch (2):
      firewire: ohci: add reset packet quirk for SB Audigy
      firewire: ohci: fix too-early completion of IR multichannel buffers

Stefan Richter (3):
      firewire: ohci: disable MSI on Ricoh controllers
      firewire: ohci: use dev_printk API
      firewire: ohci: handle register access failure in SClk domain

Then configure, build, install, and boot the kernel.  By the way, if you
already configured and built the kernel before the git pull, you can
keep the configuration and just build again; and this build will go very
quickly because only the firewire drivers will be rebuilt (if all works
as intended).

If the modified kernel can be booted, please post the firewire related
kernel log messages to the mailinglist:  All messages from boot until
suspend, and messages after suspend->resume.

If that worked, please run:

sudo dd <<< -1 of=3D/sys/module/firewire_ohci/parameters/debug

This increases verbosity of the driver.  Try to suspend and resume again,
and post the resulting kernel messages from the firewire kernel drivers.
If desired, you can switch the debug messages off again with

sudo dd <<< 0 of=3D/sys/module/firewire_ohci/parameters/debug

PS:
I tested only compilation of the firewire drivers with the ubuntu-precise
kernel + the pulled firewire o2micro branch.  I did not attempt to build
the full ubuntu-precise kernel and boot it.

PS2:
I am Cc'ing Ayan who already tested the mailed version of the patch but
alas got bad results:  A connected FireWire drive is now no longer
detected by the drivers, and there are not even any kernel messages that
would tell what happened...
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-- =3D---=3D
http://arcgraph.de/sr/

