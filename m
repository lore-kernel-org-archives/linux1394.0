From: Adrian Bunk <bunk@fs.tum.de>
Subject: ieee1394/sbp2.c doesn't compile in 2.5.45
Message-ID: <Pine.NEB.4.44.0210311336360.10655-100000@mimas.fachschaften.tu-muenchen.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 31 04:40:04 2002
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org, linux1394-devel@lists.sourceforge.net
Cc: Kernel Mailing List <linux-kernel@vger.kernel.org>

FYI:

<--  snip  -->

  gcc -Wp,-MD,drivers/ieee1394/.sbp2.o.d -D__KERNEL__ -Iinclude -Wall
-Wstrict-prototypes -Wno-trigraphs -O2 -fomit-frame-pointer
-fno-strict-aliasing -fno-common -pipe -mpreferred-stack-boundary=2
-march=k6 -Iarch/i386/mach-generic -nostdinc -iwithprefix include
-DKBUILD_BASENAME=sbp2   -c -o drivers/ieee1394/sbp2.o
drivers/ieee1394/sbp2.c
In file included from drivers/ieee1394/sbp2.c:349:
drivers/ieee1394/sbp2.h:555: parse error before `*'
drivers/ieee1394/sbp2.h:555: warning: function declaration isn't a prototype
drivers/ieee1394/sbp2.c: In function `sbp2scsi_biosparam':
drivers/ieee1394/sbp2.c:3155: `capacity' undeclared (first use in this function)
drivers/ieee1394/sbp2.c:3155: (Each undeclared identifier is reported only once
drivers/ieee1394/sbp2.c:3155: for each function it appears in.)
drivers/ieee1394/sbp2.c:3149: warning: `cylinders' might be used uninitialized in this function
make[2]: *** [drivers/ieee1394/sbp2.o] Error 1

<--  snip  -->


cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed






