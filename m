Subject: Re: Newbie Setup Questions - Re: threaded set port that
	breaks	example
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <20030201162741.B22241@morpheus>
References: <3E2F05F3.3050608@keyww.com> <20030131161948.A20573@morpheus>
	<1044124092.1255.12.camel@Godzilla> <1044125981.2199.2.camel@Godzilla> 
	<20030201162741.B22241@morpheus>
Message-Id: <1044146355.1413.20.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  1 16:40:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Dan,
   What did you mean when you said 'in a fully-configured kernel source
tree'? 

   Am I back to this issue we discussed some weeks ago where I have to
build a completely new kernel to use this stuff? I fear the answer is
yes.

   OK, I have a kernel source tree which is at least named the same as
the kernel that's running. (2.4.19.ll) It has preemptive scheduling and
low-latency patches applied, plus whatever is required for Alsa. I have
the first tarball untarred in my home directory, and have copied it to
drivers/ieee1394 in the source code tree. I then ran make xconfig and
selected a few of the most obvious 1394 options as modules. (ohci, sbp2,
raw1394, etc.)

   I then try running 'make modules' from the top of the source code
tree and fail:


[root@Godzilla linux-2.4]# make modules
gcc -Wall -Wstrict-prototypes -O2 -fomit-frame-pointer -o
scripts/split-include scripts/split-include.c
scripts/split-include include/linux/autoconf.h include/config
make -C  kernel CFLAGS="-D__KERNEL__
-I/usr/src/linux-2.4.19-1.ll/include -Wall -Wstrict-prototypes
-Wno-trigraphs -O2 -fno-strict-aliasing -fno-common -fomit-frame-pointer
-pipe -mpreferred-stack-boundary=2 -march=i686 -DMODULE -DMODVERSIONS
-include /usr/src/linux-2.4.19-1.ll/include/linux/modversions.h"
MAKING_MODULES=1 modules
make[1]: Entering directory `/usr/src/linux-2.4.19-1.ll/kernel'
make[1]: Nothing to be done for `modules'.
make[1]: Leaving directory `/usr/src/linux-2.4.19-1.ll/kernel'
make -C  drivers CFLAGS="-D__KERNEL__
-I/usr/src/linux-2.4.19-1.ll/include -Wall -Wstrict-prototypes
-Wno-trigraphs -O2 -fno-strict-aliasing -fno-common -fomit-frame-pointer
-pipe -mpreferred-stack-boundary=2 -march=i686 -DMODULE -DMODVERSIONS
-include /usr/src/linux-2.4.19-1.ll/include/linux/modversions.h"
MAKING_MODULES=1 modules
make[1]: Entering directory `/usr/src/linux-2.4.19-1.ll/drivers'
make -C block modules
make[2]: Entering directory `/usr/src/linux-2.4.19-1.ll/drivers/block'
make[2]: Nothing to be done for `modules'.
make[2]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/block'
make -C cdrom modules
make[2]: Entering directory `/usr/src/linux-2.4.19-1.ll/drivers/cdrom'
make[2]: Nothing to be done for `modules'.
make[2]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/cdrom'
make -C char modules
make[2]: Entering directory `/usr/src/linux-2.4.19-1.ll/drivers/char'
make -C drm modules
make[3]: Entering directory
`/usr/src/linux-2.4.19-1.ll/drivers/char/drm'
make[3]: Nothing to be done for `modules'.
make[3]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/char/drm'
make -C pcmcia modules
make[3]: Entering directory
`/usr/src/linux-2.4.19-1.ll/drivers/char/pcmcia'
make[3]: Nothing to be done for `modules'.
make[3]: Leaving directory
`/usr/src/linux-2.4.19-1.ll/drivers/char/pcmcia'
make[2]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/char'
make -C hotplug modules
make[2]: Entering directory `/usr/src/linux-2.4.19-1.ll/drivers/hotplug'
make[2]: Nothing to be done for `modules'.
make[2]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/hotplug'
make -C ide modules
make[2]: Entering directory `/usr/src/linux-2.4.19-1.ll/drivers/ide'
make[2]: Nothing to be done for `modules'.
make[2]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/ide'
make -C ieee1394 modules
make[2]: Entering directory
`/usr/src/linux-2.4.19-1.ll/drivers/ieee1394'
make[2]: *** No rule to make target `modules'.  Stop.
make[2]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers/ieee1394'
make[1]: *** [_modsubdir_ieee1394] Error 2
make[1]: Leaving directory `/usr/src/linux-2.4.19-1.ll/drivers'
make: *** [_mod_drivers] Error 2


   The Makefile that I've got in this ieee1394 directory is the one that
came with the first tarball.

   Any idea what I've done wrong?

Thanks,
Mark


On Sat, 2003-02-01 at 13:27, Dan Maas wrote:
> * Mark Knecht (markknecht@attbi.com) wrote:
> > Has libraw1394 changed and this causes my RPM to be out of step with
> > this example code?
> 
> Yes, dramatically! The example code uses the very new isochronous API
> that is only available in the latest SVN version of libraw1394.
> 
> You will also need the latest SVN version of the ieee1394 drivers for
> this to work.
> 
> The easiest way to obtain this code is from a tarball snapshot of the
> SVN repository. Download the following two URLs:
> 
> http://www.linux1394.org/viewcvs/trunk/ieee1394_trunk.tar.gz?tarball=1&root=Linux+IEEE-1394
> http://www.linux1394.org/viewcvs/trunk/libraw1394_trunk.tar.gz?tarball=1&root=Libraw+1394
> 
> The first URL will get you a tarball of the ieee1394 drivers. These
> files are a drop-in replacement for the directory 'drivers/ieee1394'
> in the Linux kernel sources. Copy the contents of this tarball into
> drivers/ieee1394 in a fully-configured kernel source tree, and make
> modules... You should enable CONFIG_IEEE1394, CONFIG_IEEE1394_OHCI1394,
> and CONFIG_IEEE1394_RAWIO at least, which will compile ieee1394.o (the 
> core 1394 stack), ohci1394.o (the OHCI PCI card driver), and raw1394.o
> (the user-space interface).
> 
> Next, compile and install libraw1394 from the second
> tarball. (./configure; make; make install).
> 
> Now you should be able to use the new isochronous API!
> 
> (hopefully this code will trickle down into the kernel and libraw1394
> releases before too long!)
> 
> Regards,
> Dan
> 





