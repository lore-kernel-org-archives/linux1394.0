Subject: 2.5.51 plus svn rel 698 sbp2.ko insmod oops
From: "James H. Cloos Jr." <cloos@jhcloos.com>
Message-ID: <m3adjc5aeo.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 16:50:04 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain

I first tried 2.5.51+svn w/o modules, and sbp2 was unable to find my
maxtor drive.  I'm now up with 2.5.51 w/ everything 1394 except sbp2
compiled in.  When I plugged in the cable it saw and added the node,
but did not modprobe sbp2.  (My hotplug script have not been updated
in a while.)  When I manually modprobed sbp2 I got an oops, attached
below.  It did however attach the drive and I do have it mounted.

-JimC


--=-=-=
Content-Type: text/plain
Content-Disposition: inline
Content-Description: ksymoops output of sbp2.ko insmod oops on 2.5.51-1394svn

ksymoops 2.4.2 on i686 2.5.51-jhc3.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.5.51-jhc3/ (default)
     -m /boot/System.map-2.5.51-jhc3 (default)

Error (regular_file): read_ksyms stat /proc/ksyms failed
No modules in ksyms, skipping objects
No ksyms, skipping lsmod
Unable to handle kernel NULL pointer dereference at virtual address 00000008
c016e023
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0060:[<c016e023>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010282
eax: e4ca8058   ebx: 00000000   ecx: 00000000   edx: e4ca8024
esi: c0449768   edi: e4ca8000   ebp: d7289f08   esp: d7289f00
ds: 0068   es: 0068   ss: 0068
Stack: e4ca8024 00000000 d7289f20 c0220180 e4ca8058 c0449768 00000000 00000000 
       d7289f58 c0283e87 e4ca8024 c0449768 e4ca8024 d7288000 c0449640 00000001 
       e4ca8024 00000006 00000000 00000282 e4ca8000 d99a8e20 d7289f70 c0276c5e 
 [<c0220180>] device_create_file+0x24/0x38
 [<c0283e87>] sg_attach+0x38f/0x41c
 [<c0276c5e>] scsi_attach_device+0x6e/0xd0
 [<c02777b8>] __scsi_add_host+0x5c/0x84
 [<c0277beb>] scsi_register_host+0x7f/0xb0
 [<c0127eb1>] sys_init_module+0xc1/0x18c
 [<c010a7eb>] syscall_call+0x7/0xb
Code: 8b 43 08 8d 48 68 ff 48 68 0f 88 91 03 00 00 8b 06 50 53 e8 

>>EIP; c016e022 <sysfs_create_file+1e/78>   <=====
Code;  c016e022 <sysfs_create_file+1e/78>
00000000 <_EIP>:
Code;  c016e022 <sysfs_create_file+1e/78>   <=====
   0:   8b 43 08                  mov    0x8(%ebx),%eax   <=====
Code;  c016e024 <sysfs_create_file+20/78>
   3:   8d 48 68                  lea    0x68(%eax),%ecx
Code;  c016e028 <sysfs_create_file+24/78>
   6:   ff 48 68                  decl   0x68(%eax)
Code;  c016e02a <sysfs_create_file+26/78>
   9:   0f 88 91 03 00 00         js     3a0 <_EIP+0x3a0> c016e3c2 <.text.lock.inode+14/82>
Code;  c016e030 <sysfs_create_file+2c/78>
   f:   8b 06                     mov    (%esi),%eax
Code;  c016e032 <sysfs_create_file+2e/78>
  11:   50                        push   %eax
Code;  c016e034 <sysfs_create_file+30/78>
  12:   53                        push   %ebx
Code;  c016e034 <sysfs_create_file+30/78>
  13:   e8 00 00 00 00            call   18 <_EIP+0x18> c016e03a <sysfs_create_file+36/78>


1 warning and 1 error issued.  Results may not be reliable.

--=-=-=--




