Date: Sun, 29 Apr 2012 11:30:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120429113016.48609129@stein>
In-Reply-To: <4F8E01D0.4060106@free-h.org>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8E01D0.4060106@free-h.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Anael <anael@free-h.org>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, George <ayan.george@canonical.com>, Ayan

On Apr 18 Anael wrote:
> I definitely need help in order to compile the kernel :-)

Just in case that you want to have another go at it eventually, I have got
a few comments.  Alas I can't help too much because I have not been in a
situation to install a self-compiled kernel side-by-side with a
distributor kernel for many years.  I have been using own kernels (except
during first installation), and in particular I kept the boot environment
simple enough to work without initrd (initial RAM disk, which provides a
temporary root file system before the real root file system is being
mounted).  And I never used Debian or Ubuntu, except for a brief period of
Ubuntu PPC on a G4 PowerBook some years ago.

I assumed you had sufficient documentation about the process somewhere.  I
had a brief look myself for Ubuntu specific documentation and found the
following --- of which I don't know how applicable they are to your
particular situation:
https://help.ubuntu.com/community/Kernel/Compile
https://wiki.ubuntu.com/KernelCustomBuild

> I try 3 methods :
> -> the make method
> make menuconfig <- conservating all the default configuration
> make
> make install
>=20
> =3D> I can't boot this kernel, I got error on mounting the filesystem (so=
=20
> no log too)

This method is basically what I do and am familiar with --- except that (a)
the particular configuration that you need, (b) whether something needs to
be done for an initrd, (c) the details of the installation step may need
to be quite different for your system than mine.

a)  Did you first copy the configuration of the distribution kernel before
you ran "make menuconfig"?  E.g.,
  cd src/linux-XYZ
  cp /boot/config-$(uname -r) .config

Besides "menuconfig", there are also a few interesting make targets like
  - oldconfig, which adjusts an existing .config file for the present
    kernel sources with only some interactive questions to the user about
    options that are new in this kernel and not yet present in the .config,
  - localmodconfig, which works like oldconfig but first disables any
    previous "=3Dm" option if the corresponding module is not currently
    loaded in the running kernel, resulting in a much leaner configuration.

The failure to mount the root filesystem could have been because of a
missing driver for the HDD controller, or a missing partition types
support, or missing filesystem driver.  Or it may have been because of
something amiss with the initrd.

b)  Alas I have no idea whether you should build and install an
initrd together with a self-compiled kernel, or could re-use the initrd of
the distributor kernel, or could chnge the self-built kernel to boot
without initrd.

One of the requirements for a kernel without initrd is that all device/
partition/ filesystem drivers for the root filesystem are statically
linked into the kernel image, i.e. were enabled with Y instead of M.

c)  The installation step would be affected by the initrd question as well,
by the details of bootloader configuration on your distribution (grub or
whatever), and possibly other specific details which would hopefully be
documented somewhere.

> -> Ubuntu-fr.org method
> http://doc.ubuntu-fr.org/tutoriel/comment_compiler_un_kernel_de_kernel.org
>=20
> make-kpkg --initrd buildpackage
>=20
> Make me an error on the compilation :
> > The changelog says we are creating 3.2.14+
> > However, I thought the version is 3.2.14
> > exit 4
> > make[2]: *** [sanity_check] Erreur 4
[...]

The "plus" in the version was appended because your sources were not
exactly at the tagged version but with patches merged in.  I don't know
whether this build method can be modified to proceed with such a modified
version.

> -> the third method
> http://blog.avirtualhome.com/compile-linux-kernel-3-2-for-ubuntu-11-10/
>=20
> But i'm unable to build the kernel
> > |skipabi=3D||true| |skipmodule=3D||true| |fakeroot debian||/rules| |bin=
ary-i7|
> make: *** Pas de r=C3=A8gle pour fabriquer la cible =C2=AB binary-i7 =C2=
=BB. Arr=C3=AAt.
>=20
> Linked to the unavailability of the commands
> |debian||/rules| |updateconfigs
> |
> |debian||/rules| |editconfigs|
[...]

Sounds as if some required helper package was not installed beforehand.

> If anyone have a simple / basic way to compile all of that, I should=20
> accept it with a great pleasure :)

I'm afraid the only simple way that exists is the way in which one had done
it already many many times before. :-/

If it is of any consolation:  You got actually further with method 1 than
I did when I test-built the merge result of the Ubuntu git tree plus the
o2micro branch.  I got a build error because something was missing in the
minimized configuration which I copied from a previously used mainline 3.2
kernel.  I did not attempt to correct this here because I only wanted to
verify that the patched firewire drivers are built alright, which they
were.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-- =3D=3D=3D-=3D
http://arcgraph.de/sr/

