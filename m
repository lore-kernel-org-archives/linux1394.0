From: Adrian Bunk <bunk@fs.tum.de>
Subject: Re: Linux 2.4.21-pre2
Message-ID: <20021220144808.GF27658@fs.tum.de>
References: <Pine.LNX.4.50L.0212181721340.18764-100000@freak.distro.conectiva>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.50L.0212181721340.18764-100000@freak.distro.conectiva>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 20 06:52:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Marcelo Tosatti <marcelo@conectiva.com.br>, Ben Collins <bcollins@debian.org>
Cc: lkml <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Wed, Dec 18, 2002 at 05:22:50PM -0200, Marcelo Tosatti wrote:

>...
> Summary of changes from v2.4.21-pre1 to v2.4.21-pre2
> ============================================
>...
> Ben Collins <bcollins@debian.org>:
>   o Linux1394 Firewire
>...

The changes to drivers/ieee1394/Makefile broke the compilation at least 
when compiling the ieee1394 code statically into the kernel:

1. Nothing gets built in drivers/ieee1394.

2. The final linking fails with the following error:

<--  snip  -->

...
        -o vmlinux
ld: cannot open drivers/ieee1394/ieee1394drv.o: No such file or directory
make: *** [vmlinux] Error 1

<--  snip  -->


cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




