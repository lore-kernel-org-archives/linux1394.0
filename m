Subject: Help with Nightly Tarballs
From: Mark Knecht <markknecht@attbi.com>
Message-Id: <1044127733.4688.10.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  1 11:30:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Hi,
   I'm trying to compile Dan's example.c file, but unfortunately it does
not compile against the tarball we are instructed to download on the
installation page of Linux1394.org:

http://www.linux1394.org/start_install.html

   I am assuming that libraw1394 has possibly changed and the example.c
code is no longer compatible with it. Is this correct?

   I then went to the Subversion page on Linux1394.org

http://www.linux1394.org/svn.html

and am told that I can download a nightly tarball. I did this, but when
I try to compile it it fails with:

[root@Godzilla trunk]# make
cc    -c -o ieee1394_core.o ieee1394_core.c
In file included from ieee1394_core.c:29:
/usr/include/linux/interrupt.h:44:25: asm/hardirq.h: No such file or
directory
/usr/include/linux/interrupt.h:45:25: asm/softirq.h: No such file or
directory
In file included from /usr/include/linux/pagemap.h:15,
                 from /usr/include/linux/locks.h:8,
                 from /usr/include/linux/devfs_fs_kernel.h:6,
                 from ieee1394_core.h:6,
                 from ieee1394_core.c:39:
/usr/include/asm/pgtable.h:17:24: asm/fixmap.h: No such file or
directory
In file included from /usr/include/linux/highmem.h:5,
                 from /usr/include/linux/pagemap.h:16,
                 from /usr/include/linux/locks.h:8,
                 from /usr/include/linux/devfs_fs_kernel.h:6,
                 from ieee1394_core.h:6,
                 from ieee1394_core.c:39:
/usr/include/asm/pgalloc.h:6:24: asm/fixmap.h: No such file or directory
make: *** [ieee1394_core.o] Error 1
[root@Godzilla trunk]#


   This part is beyond me. Do this tarball compile require that the
kernel source code be installed? What do you do if you cannot get that?

   Assuming the above assumption is correct, then is there anyway that I
could patch up the tarball that does build (0.9.0) with the nightly
tarball source code?

   Basically, I don't know how to get there...

Thanks in advance again,
Mark




