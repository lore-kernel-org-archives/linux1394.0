From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: Fw: 2.5.68-mm1 & firewire
Message-Id: <20030420154049.3d52c9da.rddunlap@osdl.org>
In-Reply-To: <20030420151622.0c129c46.akpm@digeo.com>
References: <20030420151622.0c129c46.akpm@digeo.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 15:41:07 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@digeo.com>
Cc: linux1394-devel@lists.sourceforge.net

or at least build with CONFIG_SMP=y

~Randy


On Sun, 20 Apr 2003 15:16:22 -0700 Andrew Morton <akpm@digeo.com> wrote:

| 
| Can someone there pleeeeze buy an SMP machine?
| 
| 
| 
| Begin forwarded message:
| 
| Date: 20 Apr 2003 23:03:32 +0100
| From: antonio.meireles@epandemic.com
| To: akpm@digeo.com
| Subject: 2.5.68-mm1 & firewire
| 
| 
| Hi!
| 
| it  s just to let you know that firewire seems borked on 2.5.68-mm1.
| 
| Keep the good work 
| 
| 
| Happy Easter
| 
| Antonio Meireles, aka datashark@gentoo.org
| --x--
| 
|         gcc -Wp,-MD,drivers/ieee1394/.highlevel.o.d -D__KERNEL__
|         -Iinclude -Wall -Wstrict-prototypes -Wno-trigraphs -O2
|         -fno-strict-aliasing -fno-common -pipe
|         -mpreferred-stack-boundary=2 -march=pentium4
|         -Iinclude/asm-i386/mach-default -nostdinc
|         -iwithprefix include -DMODULE   -DKBUILD_BASENAME=highlevel
|         -DKBUILD_MODNAME=ieee1394 -c -o drivers/ieee1394/highlevel.o
|         drivers/ieee1394/highlevel.c
|         drivers/ieee1394/highlevel.c: In function `hpsb_get_hostinfo':
|         drivers/ieee1394/highlevel.c:75: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:79: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_create_hostinfo':
|         drivers/ieee1394/highlevel.c:92: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:94: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c:115: warning: passing arg 1 of
|         `_raw_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:117: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function `hpsb_set_hostinfo':
|         drivers/ieee1394/highlevel.c:129: warning: passing arg 1 of
|         `_raw_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:141: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_destroy_hostinfo':
|         drivers/ieee1394/highlevel.c:151: warning: passing arg 1 of
|         `_raw_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:157: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_set_hostinfo_key':
|         drivers/ieee1394/highlevel.c:167: warning: passing arg 1 of
|         `_raw_write_trylock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:167: warning: passing arg 1 of
|         `__preempt_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:171: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_get_hostinfo_key':
|         drivers/ieee1394/highlevel.c:182: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:186: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_get_hostinfo_bykey':
|         drivers/ieee1394/highlevel.c:198: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:206: structure has no member named
|         `lock'
|         make[2]: *** [drivers/ieee1394/highlevel.o] Error 1
|         make[1]: *** [drivers/ieee1394] Error 2
|         make: *** [drivers] Error 2
|         zugzwang linux-2.5.68-mm1 #gcc
|         -Wp,-MD,drivers/ieee1394/.highlevel.o.d -D__KERNEL__ -Iinclude
|         -Wall -Wstrict-prototypes -Wno-trigraphs -O2
|         -fno-strict-aliasing -fno-common -pipe
|         -mpreferred-stack-boundary=2 -march=pentium4
|         -Iinclude/asm-i386/mach-default -nostdinc
|         -iwithprefix include -DMODULE   -DKBUILD_BASENAME=highlevel
|         -DKBUILD_MODNAME=ieee1394 -c -o drivers/ieee1394/highlevel.o
|         drivers/ieee1394/highlevel.c
|         drivers/ieee1394/highlevel.c: In function `hpsb_get_hostinfo':
|         drivers/ieee1394/highlevel.c:75: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:79: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_create_hostinfo':
|         drivers/ieee1394/highlevel.c:92: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:94: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c:115: warning: passing arg 1 of
|         `_raw_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:117: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function `hpsb_set_hostinfo':
|         drivers/ieee1394/highlevel.c:129: warning: passing arg 1 of
|         `_raw_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:141: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_destroy_hostinfo':
|         drivers/ieee1394/highlevel.c:151: warning: passing arg 1 of
|         `_raw_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:157: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_set_hostinfo_key':
|         drivers/ieee1394/highlevel.c:167: warning: passing arg 1 of
|         `_raw_write_trylock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:167: warning: passing arg 1 of
|         `__preempt_write_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:171: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_get_hostinfo_key':
|         drivers/ieee1394/highlevel.c:182: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:186: structure has no member named
|         `lock'
|         drivers/ieee1394/highlevel.c: In function
|         `hpsb_get_hostinfo_bykey':
|         drivers/ieee1394/highlevel.c:198: warning: passing arg 1 of
|         `_raw_read_lock' from incompatible pointer type
|         drivers/ieee1394/highlevel.c:206: structure has no member named
|         `lock'
|         make[2]: *** [drivers/ieee1394/highlevel.o] Error 1
|         make[1]: *** [drivers/ieee1394] Error 2
|         make: *** [drivers] Error 2
|         zugzwang linux-2.5.68-mm1 #
|         
|         
| 
| -- 
| Antonio Meireles <antonio.meireles@epandemic.com>
| epandemic.com



