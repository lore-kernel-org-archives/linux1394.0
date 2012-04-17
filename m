Message-ID: <4F8E01D0.4060106@free-h.org>
Date: Wed, 18 Apr 2012 01:50:40 +0200
From: Anael <anael@free-h.org>
MIME-Version: 1.0
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein>
In-Reply-To: <20120417221519.3c80385d@stein>
Content-Type: multipart/alternative;
	boundary="------------030504010000070501030005"
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Ayan George <ayan.george@canonical.com>

This is a multi-part message in MIME format.
--------------030504010000070501030005
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable

Le 17/04/2012 22:15, Stefan Richter a =C3=A9crit :
> It's just sheer laziness.
>
> Now that you reminded me, I finally put a small v3.2 based git branch
> together which can be pulled on top of current
> git://kernel.ubuntu.com/ubuntu/ubuntu-precise.git master.
>
> In your clone of ubuntu-precise.git, you can now do something like
>
>    git checkout -b o2micro master
>
> This switches to a new branch called "o2micro", so that the master
> branch won't be altered by the next steps.
>
>    git pull git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1=
394.git o2micro
>
> This should result in output like this:
>
>  From git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394
>   * branch            o2micro    ->  FETCH_HEAD
> Auto-merging drivers/firewire/ohci.c
> Merge made by the 'recursive' strategy.
>   drivers/firewire/core-card.c        |    8 +-
>   drivers/firewire/core-cdev.c        |    4 +-
>   drivers/firewire/core-iso.c         |    4 +-
>   drivers/firewire/core-transaction.c |   26 +-
>   drivers/firewire/core.h             |    6 +-
>   drivers/firewire/net.c              |    4 +-
>   drivers/firewire/ohci.c             |  638 ++++++++++++++++++++++++----=
-------
>   drivers/firewire/ohci.h             |   47 ++--
>   include/linux/firewire.h            |    2 +-
>   9 files changed, 487 insertions(+), 252 deletions(-)
>
> If you then run "gitk", it should show you that you have six new
> commits since master.  Or you can also list them with git:
>
>    git shortlog master..
>
> Anael (1):
>        Merge branch 'o2micro' of git://git.kernel.org/.../ieee1394/linux1=
394 into o2micro
>
> Clemens Ladisch (2):
>        firewire: ohci: add reset packet quirk for SB Audigy
>        firewire: ohci: fix too-early completion of IR multichannel buffers
>
> Stefan Richter (3):
>        firewire: ohci: disable MSI on Ricoh controllers
>        firewire: ohci: use dev_printk API
>        firewire: ohci: handle register access failure in SClk domain
>
> Then configure, build, install, and boot the kernel.  By the way, if you
> already configured and built the kernel before the git pull, you can
> keep the configuration and just build again; and this build will go very
> quickly because only the firewire drivers will be rebuilt (if all works
> as intended).
>
> If the modified kernel can be booted, please post the firewire related
> kernel log messages to the mailinglist:  All messages from boot until
> suspend, and messages after suspend->resume.
>
> If that worked, please run:
>
> sudo dd<<<  -1 of=3D/sys/module/firewire_ohci/parameters/debug
>
> This increases verbosity of the driver.  Try to suspend and resume again,
> and post the resulting kernel messages from the firewire kernel drivers.
> If desired, you can switch the debug messages off again with
>
> sudo dd<<<  0 of=3D/sys/module/firewire_ohci/parameters/debug
>
> PS:
> I tested only compilation of the firewire drivers with the ubuntu-precise
> kernel + the pulled firewire o2micro branch.  I did not attempt to build
> the full ubuntu-precise kernel and boot it.
>
> PS2:
> I am Cc'ing Ayan who already tested the mailed version of the patch but
> alas got bad results:  A connected FireWire drive is now no longer
> detected by the drivers, and there are not even any kernel messages that
> would tell what happened...

Thanks for the update Stefan !

I definitely need help in order to compile the kernel :-)

I try 3 methods :
-> the make method
make menuconfig <- conservating all the default configuration
make
make install

=3D> I can't boot this kernel, I got error on mounting the filesystem (so=20
no log too)

-> Ubuntu-fr.org method
http://doc.ubuntu-fr.org/tutoriel/comment_compiler_un_kernel_de_kernel.org

make-kpkg --initrd buildpackage

Make me an error on the compilation :
> The changelog says we are creating 3.2.14+
> However, I thought the version is 3.2.14
> exit 4
> make[2]: *** [sanity_check] Erreur 4
> make[2]: quittant le r=C3=A9pertoire =C2=AB /home/mobiliaa/git/master =C2=
=BB
> make[1]: *** [debian/stamp/do-pre-build-arch] Erreur 2
> make[1]: quittant le r=C3=A9pertoire =C2=AB /home/mobiliaa/git/master =C2=
=BB
> dpkg-buildpackage: erreur: debian/rules build a produit une erreur de=20
> sortie de type 2
> make: *** [debian/stamp/build/buildpackage] Erreur 2

-> the third method
http://blog.avirtualhome.com/compile-linux-kernel-3-2-for-ubuntu-11-10/

But i'm unable to build the kernel
> |skipabi=3D||true| |skipmodule=3D||true| |fakeroot debian||/rules| |binar=
y-i7|
make: *** Pas de r=C3=A8gle pour fabriquer la cible =C2=AB binary-i7 =C2=BB=
. Arr=C3=AAt.

Linked to the unavailability of the commands
|debian||/rules| |updateconfigs
|
|debian||/rules| |editconfigs|


If anyone have a simple / basic way to compile all of that, I should=20
accept it with a great pleasure :)

Regards,
Anael

--------------030504010000070501030005
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<html>
  <head>
    <meta content=3D"text/html; charset=3DUTF-8" http-equiv=3D"Content-Type=
">
  </head>
  <body bgcolor=3D"#FFFFFF" text=3D"#000000">
    Le 17/04/2012 22:15, Stefan Richter a =C3=A9crit=C2=A0:<br>
    <blockquote cite=3D"mid:20120417221519.3c80385d@stein" type=3D"cit=
e">
      <pre wrap=3D"">It's just sheer laziness.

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

>>>From git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394
 * branch            o2micro    -&gt; FETCH_HEAD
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
suspend, and messages after suspend-&gt;resume.

If that worked, please run:

sudo dd &lt;&lt;&lt; -1 of=3D/sys/module/firewire_ohci/parameters/debug

This increases verbosity of the driver.  Try to suspend and resume again,
and post the resulting kernel messages from the firewire kernel drivers.
If desired, you can switch the debug messages off again with

sudo dd &lt;&lt;&lt; 0 of=3D/sys/module/firewire_ohci/parameters/debug

PS:
I tested only compilation of the firewire drivers with the ubuntu-precise
kernel + the pulled firewire o2micro branch.  I did not attempt to build
the full ubuntu-precise kernel and boot it.

PS2:
I am Cc'ing Ayan who already tested the mailed version of the patch but
alas got bad results:  A connected FireWire drive is now no longer
detected by the drivers, and there are not even any kernel messages that
would tell what happened...
</pre>
    </blockquote>
    <br>
    Thanks for the update Stefan !<br>
    <br>
    I definitely need help in order to compile the kernel :-)<br>
    <br>
    I try 3 methods :<br>
    -&gt; the make method<br>
    make menuconfig &lt;- conservating all the default configuration<br>
    make<br>
    make install<br>
    <br>
    =3D&gt; I can't boot this kernel, I got error on mounting the
    filesystem (so no log too)<br>
    <br>
    -&gt; Ubuntu-fr.org method<br>
<a class=3D"moz-txt-link-freetext" href=3D"http://doc.ubuntu-fr.org/tutorie=
l/comment_compiler_un_kernel_de_kernel.org">http://doc.ubuntu-fr.org/tutori=
el/comment_compiler_un_kernel_de_kernel.org</a><br>
    <br>
    <pre class=3D"code">make-kpkg --initrd buildpackage
</pre>
    Make me an error on the compilation : <br>
    <blockquote type=3D"cite">The changelog says we are creating 3.2.14+<br>
      However, I thought the version is 3.2.14<br>
      exit 4<br>
      make[2]: *** [sanity_check] Erreur 4<br>
      make[2]: quittant le r=C3=A9pertoire =C2=AB /home/mobiliaa/git/master=
 =C2=BB<br>
      make[1]: *** [debian/stamp/do-pre-build-arch] Erreur 2<br>
      make[1]: quittant le r=C3=A9pertoire =C2=AB /home/mobiliaa/git/master=
 =C2=BB<br>
      dpkg-buildpackage: erreur: debian/rules build a produit une erreur
      de sortie de type 2<br>
      make: *** [debian/stamp/build/buildpackage] Erreur 2<br>
    </blockquote>
    <br>
    -&gt; the third method<br>
<a class=3D"moz-txt-link-freetext" href=3D"http://blog.avirtualhome.com/com=
pile-linux-kernel-3-2-for-ubuntu-11-10/">http://blog.avirtualhome.com/compi=
le-linux-kernel-3-2-for-ubuntu-11-10/</a><br>
    <br>
    But i'm unable to build the kernel<br>
    <blockquote type=3D"cite">
      <div class=3D"container">
        <div class=3D"line number1 index0 alt2"><code class=3D"bash plain">=
skipabi=3D</code><code
            class=3D"bash functions">true</code> <code class=3D"bash plain"=
>skipmodule=3D</code><code
            class=3D"bash functions">true</code> <code class=3D"bash plain"=
>fakeroot
            debian</code><code class=3D"bash plain">/rules</code> <code
            class=3D"bash plain">binary-i7</code></div>
      </div>
    </blockquote>
    make: *** Pas de r=C3=A8gle pour fabriquer la cible =C2=AB binary-i7 =
=C2=BB. Arr=C3=AAt.<br>
    <br>
    Linked to the unavailability of the commands <br>
    <div class=3D"line number3 index2 alt2"><code class=3D"bash plain">debi=
an</code><code
        class=3D"bash plain">/rules</code> <code class=3D"bash plain">updat=
econfigs<br>
      </code>
      <div class=3D"line number3 index2 alt2"><code class=3D"bash plain">de=
bian</code><code
          class=3D"bash plain">/rules</code> <code class=3D"bash plain">edi=
tconfigs</code></div>
      <br>
    </div>
    <br>
    If anyone have a simple / basic way to compile all of that, I should
    accept it with a great pleasure :)<br>
    <br>
    Regards,<br>
    Anael<br>
  </body>
</html>

--------------030504010000070501030005--

