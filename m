Message-Id: <200306102345.h5ANjIwV008421@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel preempt patch
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 16:46:04 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 9 Jun, I wrote:
> Please add.

I elaborate.
The patch is supposed to fix compile errors like that:

gcc -D__KERNEL__ -I/usr/src/linux-2.4.21-0.16mm-mdk/include  -Wall -Wstrict-prototypes -Wno-trigraphs -O3 -fno-strict-aliasing -fno-common -fomit-frame-pointer -pipe -mpreferred-stack-boundary=2 -march=i686 -DMODULE -DMODVERSIONS -include /usr/src/linux-2.4.21-0.16mm-mdk/include/linux/modversions.h  -nostdinc -iwithprefix include -DKBUILD_BASENAME=csr  -c -o csr.o csr.c
csr.c: In function `hpsb_update_config_rom_Rafc3aa1c':
csr.c:122: `current' undeclared (first use in this function)
csr.c:122: (Each undeclared identifier is reported only once
csr.c:122: for each function it appears in.)
csr.c:133: warning: implicit declaration of function `preempt_schedule_R707f93dd'
csr.c: In function `hpsb_get_config_rom_Rab6c5a35':
csr.c:143: `current' undeclared (first use in this function)
csr.c: In function `read_maps':
csr.c:165: `current' undeclared (first use in this function)
csr.c: In function `lock_regs':
csr.c:427: `current' undeclared (first use in this function)
csr.c: In function `lock64_regs':
csr.c:583: `current' undeclared (first use in this function)
make[2]: *** [csr.o] Error 1

The mentioned kernel "linux-2.4.21-0.16mm-mdk" is an example for
a kernel
- with defective ieee1394 drivers in it that are best cured by
  sources fetched from svn.linux1394.org,
- with the preempt patch contained already when it comes "out of
  the box" (i.e. the person who tries to compile the kernel is
  not necessarily one of those who instantly know they have to
  add a certain #include here and there).

I added #ifdef's to implicitely document the purpose of the
#include and to leave csr.h unchanged for all kernels that don't
have preemption applied or enabled. So it doesn't hurd that much
if you add the patch. :)
-- 
Stefan Richter
-=====-=--== -==- -=-==
http://arcgraph.de/sr/




