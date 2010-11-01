Date: Tue, 2 Nov 2010 00:23:26 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 2.0.6 released
Message-ID: <tkrat.c929664161961265@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

Hi all,

I just tagged libraw1394.git:master at kernel.org as v2.0.6.
(Gitweb: http://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git)

This release brings again several fixes for using libraw1394 on top of
the firewire-core kernel driver (as opposed to the raw1394 which is
going to be removed in kernel 2.6.37).  Notably, request reception
a.k.a. address range mapping was fixed to report proper sender node IDs
and extended tcodes to the application.

Note, this and some of the other updates require linux-headers 2.6.36 or
later to be present when libraw1394 is being built.  Otherwise, the
fixes will not be built into the library, and libraw1394 will behave
mostly like v2.0.5 did.  (Likewise, kernel 2.6.36 is required at runtime
for some of these updates to be in effect.  You can run brand new
libraw1394 on older kernels and vice versa, but you would miss those
fixes and features.)

I also uploaded a tarball, but not yet at the usual place but to:
https://www.kernel.org/pub/linux/kernel/people/stefanr/libraw1394-2.0.6.tar=
.gz
Would somebody please have a look at this tarball and check whether it
is alright?  After all, it is the first time that I attempted the
complex procedure that is "make dist".  If it turned out well, I will
move it to https://www.kernel.org/pub/linux/libs/ieee1394/ and
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/.  Thanks for help.

(Actually, neither the commits nor the tarball are there yet at this
very moment.  I guess it takes a while to appear at the frontend
servers, especially since the master server was replaced just before I
uploaded it all, and now a boatload of git and ftp data needs to be
resynchronized, apparently.)

Shortlog of v2.0.5..v2.0.6:

Peter Hurley (1):
      Fix for overlooked device HUP with 'firewire' stack

Sebastian Sch=FCppel (1):
      update README: replace outdated link to wiki

Stefan Richter (18):
      Fix "make doc".
      Document contact address (linux1394-devel) more clearly
      doc: let "make clean" remove generated HTML files
      Fix documentation of return values of raw1394_start_ family of functi=
ons
      Add missing malloc failure checks
      Fix raw1394_iso_stop on firewire-core
      Treat the kernel's iso context handle as opaque item
      Always imply iso shutdown in fw_destroy_handle
      tools/testlibraw: Fix a harmless format string bug
      tools/dumpiso: Add write() return code checks, fix harmless format st=
ring bug
      Do not use a random FW_CDEV_VERSION as our implemented ABI version
      Rename a few kernel ABI testing helpers
      Fix FCP and ARM source node ID on firewire-core
      Filter incoming requests per card
      Implement raw1394_(start_)phy_packet_write() on firewire-core
      Be more careful when copying response payloads on firewire-core
      arm on firewire-core: Remove leftover debug printfs
      configure.ac, Changelog, NEWS etc.: update to version 2.0.6

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D-=3D=3D ----=3D
http://arcgraph.de/sr/





