MIME-Version: 1.0
Date: Wed, 26 Oct 2011 08:38:52 -0600
Message-ID: <CAH0rMsvq-dA_sDO73g6jLbfHjvRCeLxeLTB6=BvQhC-v+n8DOA@mail.gmail.com>
Subject: jujuutils-0.1 fails to compile
From: Christopher Hogan <chris.c.hogan@gmail.com>
Content-Type: text/plain; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Wanted to give this package a try to see if I can diagnose some
problems with Juju. However, I can't get it to compile. It fails with
the following:

./configure --prefix=3D/usr --build=3Di686-pc-linux-gnu
--host=3Di686-pc-linux-gnu --mandir=3D/usr/share/man
--infodir=3D/usr/share/info --datadir=3D/usr/share --sysconfdir=3D/etc
--localstatedir=3D/var/lib --disable-dependency-tracking
checking for a BSD-compatible install... /usr/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for i686-pc-linux-gnu-gcc... i686-pc-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether i686-pc-linux-gnu-gcc accepts -g... yes
checking for i686-pc-linux-gnu-gcc option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of i686-pc-linux-gnu-gcc... none
checking how to run the C preprocessor... i686-pc-linux-gnu-gcc -E
checking for grep that handles long lines and -e... /bin/grep
checking for egrep... /bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for asm/byteorder.h... yes
checking for linux/firewire-cdev.h... yes
checking for linux/firewire-constants.h... yes
checking whether FW_CDEV_EVENT_REQUEST2 is declared... yes
checking for cdev ABI version 4... yes
configure: creating ./config.status
config.status: creating README
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/lsfirewire
config.status: creating src/lsfirewire.8
config.status: creating src/lsfirewirephy.8
config.status: creating src/firewire-request.8
config.status: creating src/firewire-phy-command.8
config.status: executing depfiles commands
>>> Source configured.
>>> Compiling source in /var/tmp/portage/sys-apps/jujuutils-0.1/work/jujuut=
ils-0.1 ...
make -j2
Making all in src
make[1]: Entering directory
`/var/tmp/portage/sys-apps/jujuutils-0.1/work/jujuutils-0.1/src'
  CC     firewire-request.o
i686-pc-linux-gnu-gcc -DPACKAGE_NAME=3D\"Juju\ utils\"
-DPACKAGE_TARNAME=3D\"jujuutils\" -DPACKAGE_VERSION=3D\"0.1\"
-DPACKAGE_STRING=3D\"Juju\ utils\ 0.1\"
-DPACKAGE_BUGREPORT=3D\"linux1394-devel@lists.sourceforge.net\"
-DPACKAGE_URL=3D\"http://code.google.com/p/jujuutils/\" -DSTDC_HEADERS=3D1
-DHAVE_SYS_TYPES_H=3D1 -DHAVE_SYS_STAT_H=3D1 -DHAVE_STDLIB_H=3D1
-DHAVE_STRING_H=3D1 -DHAVE_MEMORY_H=3D1 -DHAVE_STRINGS_H=3D1
-DHAVE_INTTYPES_H=3D1 -DHAVE_STDINT_H=3D1 -DHAVE_UNISTD_H=3D1
-DHAVE_ASM_BYTEORDER_H=3D1 -DHAVE_LINUX_FIREWIRE_CDEV_H=3D1
-DHAVE_LINUX_FIREWIRE_CONSTANTS_H=3D1 -DHAVE_CDEV_4=3D1 -I.
-march=3Dathlon-xp -pipe -O2 -c firewire-request.c
  CC     lsfirewirephy.o
i686-pc-linux-gnu-gcc -DPACKAGE_NAME=3D\"Juju\ utils\"
-DPACKAGE_TARNAME=3D\"jujuutils\" -DPACKAGE_VERSION=3D\"0.1\"
-DPACKAGE_STRING=3D\"Juju\ utils\ 0.1\"
-DPACKAGE_BUGREPORT=3D\"linux1394-devel@lists.sourceforge.net\"
-DPACKAGE_URL=3D\"http://code.google.com/p/jujuutils/\" -DSTDC_HEADERS=3D1
-DHAVE_SYS_TYPES_H=3D1 -DHAVE_SYS_STAT_H=3D1 -DHAVE_STDLIB_H=3D1
-DHAVE_STRING_H=3D1 -DHAVE_MEMORY_H=3D1 -DHAVE_STRINGS_H=3D1
-DHAVE_INTTYPES_H=3D1 -DHAVE_STDINT_H=3D1 -DHAVE_UNISTD_H=3D1
-DHAVE_ASM_BYTEORDER_H=3D1 -DHAVE_LINUX_FIREWIRE_CDEV_H=3D1
-DHAVE_LINUX_FIREWIRE_CONSTANTS_H=3D1 -DHAVE_CDEV_4=3D1 -I.
-march=3Dathlon-xp -pipe -O2 -c lsfirewirephy.c
firewire-request.c: In function =91open_device=92:
firewire-request.c:73: warning: cast from pointer to integer of different s=
ize
firewire-request.c: In function =91do_write_request=92:
firewire-request.c:189: warning: cast from pointer to integer of different =
size
firewire-request.c: In function =91do_lock_request=92:
firewire-request.c:241: warning: cast from pointer to integer of different =
size
lsfirewirephy.c: In function =91open_device=92:
lsfirewirephy.c:171: warning: cast from pointer to integer of different size
firewire-request.c: In function =91do_fcp=92:
firewire-request.c:323: warning: cast from pointer to integer of different =
size
make[1]: *** No rule to make target `crpp', needed by `all-am'.  Stop.
make[1]: *** Waiting for unfinished jobs....
  CC     firewire-phy-command.o
i686-pc-linux-gnu-gcc -DPACKAGE_NAME=3D\"Juju\ utils\"
-DPACKAGE_TARNAME=3D\"jujuutils\" -DPACKAGE_VERSION=3D\"0.1\"
-DPACKAGE_STRING=3D\"Juju\ utils\ 0.1\"
-DPACKAGE_BUGREPORT=3D\"linux1394-devel@lists.sourceforge.net\"
-DPACKAGE_URL=3D\"http://code.google.com/p/jujuutils/\" -DSTDC_HEADERS=3D1
-DHAVE_SYS_TYPES_H=3D1 -DHAVE_SYS_STAT_H=3D1 -DHAVE_STDLIB_H=3D1
-DHAVE_STRING_H=3D1 -DHAVE_MEMORY_H=3D1 -DHAVE_STRINGS_H=3D1
-DHAVE_INTTYPES_H=3D1 -DHAVE_STDINT_H=3D1 -DHAVE_UNISTD_H=3D1
-DHAVE_ASM_BYTEORDER_H=3D1 -DHAVE_LINUX_FIREWIRE_CDEV_H=3D1
-DHAVE_LINUX_FIREWIRE_CONSTANTS_H=3D1 -DHAVE_CDEV_4=3D1 -I.
-march=3Dathlon-xp -pipe -O2 -c firewire-phy-command.c
firewire-phy-command.c: In function =91open_all_nodes=92:
firewire-phy-command.c:125: warning: cast from pointer to integer of
different size
firewire-phy-command.c: In function =91find_param_node=92:
firewire-phy-command.c:263: warning: cast from pointer to integer of
different size
make[1]: Leaving directory
`/var/tmp/portage/sys-apps/jujuutils-0.1/work/jujuutils-0.1/src'
make: *** [all-recursive] Error 1

Is there something I need to do outside of the standard .configure &&
make && make install?

Thanks!

Christopher Hogan
chris.c.hogan@gmail.com



