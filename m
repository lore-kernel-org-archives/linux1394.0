From: Thomas Deselaers <thomas@deselaers.de>
Subject: Kernel panic with 2.6.4 and 2.6.5,
 but not with 2.6.3 using ieee harddrive
Reply-to: Thomas Deselaers <thomas@deselaers.de>
Message-id: <20040413202131.GA3131@brutus.hitnet.rwth-aachen.de>
MIME-version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 13 13:27:03 2004
Content-type: text/plain; charset="iso-8859-15"
Content-Transfer-Encoding: quoted-printable
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

Using an ieee harddrive with 2.6.5 (and 2.6.4) results in a kernel panic
when writing some MB to the drive.

Here an excerpt from /var/log/messages when pluggin in the drive:

Apr 13 22:10:33 brutus kernel: scsi2 : SCSI emulation for IEEE-1394 SBP-2 D=
evices
Apr 13 22:10:34 brutus kernel: ieee1394: sbp2: Logged into SBP-2 device
Apr 13 22:10:34 brutus kernel:   Vendor: SAMSUNG   Model: SP1614N          =
 Rev:=20=20=20=20=20
Apr 13 22:10:34 brutus kernel:   Type:   Direct-Access                     =
 ANSI SCSI revision: 06
Apr 13 22:10:34 brutus kernel: SCSI device sdb: 312581808 512-byte hdwr sec=
tors (160042 MB)
Apr 13 22:10:35 brutus kernel:  /dev/scsi/host2/bus0/target0/lun0: p1
Apr 13 22:10:35 brutus kernel: Attached scsi disk sdb at scsi2, channel 0, =
id 0, lun 0
Apr 13 22:10:35 brutus scsi.agent[3160]: disk at /devices/pci0000:00/0000:0=
0:1e.0/0000:02:01.2/fw-host0/00024501e0454647/00024501e0454647-0/host2/2:0:=
0:0

=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20
After some time writing to the device (no matter whether I read from net or=
=20
from ide drives) I get the following kernel panic (written by hand, I don't=
 have no=20
serial cable):


----------------------------------------------------------------------------
Unable to handle kernel paging request at virtual address 00100104
  printing eip:
f18aa978
*pde =3D 00000000
Oops: 0002 [#1]
CPU:    0
EIP:    0060:[<f18aa978>]    Tainted: P
EFLAGS: 00010047   (2.6.5)
EIP is at hpsb_packet_sent+0x26/0x83 [ieee1394]
eax: 00100100  ebx: efc28000  ecx: ccbcce00  edx: 00200200
esi: 00000001  edi: ccbcce00  ebp: efc29e68  esp: c02fdf18
ds: 007b   es: 007b  ss: 0068
Process swapper (pid: 0, threadinfo=3Dc02fc000 task=3Dc0290a20)
Stack: efc29fa0 f184c452 efc28000 ccbcce00 00000001 00000020 00000282 00000=
000
       c032b828 0000000a 00000046 c011e76f efc29fa0 00000001 c011e5d6 c032b=
828
       0000000b 00000580 c02f4f80 eef6e880 c01092dd 0000000b c02f4f80 00000=
001
Call trace:
 [<f184c452>] dma_trm_tasklet+0x85/0x153 [ohci1394]
 [<c011e76f>] tasklet_action+0x40/0x61
 [<c011e5d6>] do_softirq+0x92/0x94
 [<c01092dd>] do_IRQ+0xc4/0xdf
 [<c0107938>] common_interrupt+0x18/0x20
 [<f19dc23b>] acpi_processor_idle+0xd2/0x1c4 [processor]
 [<c010509f>] cpu_idle+0x2c/0x35
 [<c02fe6d9>] start_kernel+0x152/0x16e
 [<c02fe44b>] unknown_bootoption+0x0/0x110

Code: 89 50 04 89 02 c7 41 04 00 02 20 00 c7 01 00 01 10 00 c6 41
 <0>Kernel panic: Fatal exception in interrupt
In interrupt handler - not syncing
----------------------------------------------------------------------------

The ksymoops output for this is the following:

----------------------------------------------------------------------------
ksymoops 2.4.9 on i686 2.6.5.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.6.5/ (default)
     -m /boot/System.map-2.6.5 (default)

Warning: You did not tell me where to find symbol information.  I will
assume that the log matches the kernel and modules that are running
right now and I'll use the default options above for symbol resolution.
If the current kernel and/or modules do not match the log, you can get
more accurate output by telling me the kernel version and where to find
map, modules, ksyms etc.  ksymoops -h explains the options.

Error (regular_file): read_ksyms stat /proc/ksyms failed
No modules in ksyms, skipping objects
No ksyms, skipping lsmod
Unable to handle kernel paging request at virtual address 00100104
f18aa978
*pde =3D 00000000
Oops: 0002 [#1]
CPU:    0
EIP:    0060:[<f18aa978>]    Tainted: P
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010047   (2.6.5)
eax: 00100100  ebx: efc28000  ecx: ccbcce00  edx: 00200200
esi: 00000001  edi: ccbcce00  ebp: efc29e68  esp: c02fdf18
ds: 007b   es: 007b  ss: 0068
Stack: efc29fa0 f184c452 efc28000 ccbcce00 00000001 00000020 00000282 00000=
000
       c032b828 0000000a 00000046 c011e76f efc29fa0 00000001 c011e5d6 c032b=
828
       0000000b 00000580 c02f4f80 eef6e880 c01092dd 0000000b c02f4f80 00000=
001
Call trace:
 [<f184c452>] dma_trm_tasklet+0x85/0x153 [ohci1394]
 [<c011e76f>] tasklet_action+0x40/0x61
 [<c011e5d6>] do_softirq+0x92/0x94
 [<c01092dd>] do_IRQ+0xc4/0xdf
 [<c0107938>] common_interrupt+0x18/0x20
 [<f19dc23b>] acpi_processor_idle+0xd2/0x1c4 [processor]
 [<c010509f>] cpu_idle+0x2c/0x35
 [<c02fe6d9>] start_kernel+0x152/0x16e
 [<c02fe44b>] unknown_bootoption+0x0/0x110
Code: 89 50 04 89 02 c7 41 04 00 02 20 00 c7 01 00 01 10 00 c6 41


>>EIP; f18aa978 <__crc_generic_file_writev+8679d/1384a7>   <=3D=3D=3D=3D=3D

>>ebx; efc28000 <__crc_find_bus+19eb9b/1c0e7e>
>>ecx; ccbcce00 <__crc_proc_dointvec_userhz_jiffies+30ba99/572b9f>
>>edi; ccbcce00 <__crc_proc_dointvec_userhz_jiffies+30ba99/572b9f>
>>ebp; efc29e68 <__crc_find_bus+1a0a03/1c0e7e>
>>esp; c02fdf18 <init_thread_union+1f18/2000>

Trace; f184c452 <__crc_generic_file_writev+28277/1384a7>
Trace; c011e76f <tasklet_action+40/61>
Trace; c011e5d6 <do_softirq+92/94>
Trace; c01092dd <do_IRQ+c4/df>
Trace; c0107938 <common_interrupt+18/20>
Trace; f19dc23b <__crc_SELECT_MASK+21721/1467fd>
Trace; c010509f <cpu_idle+2c/35>
Trace; c02fe6d9 <start_kernel+152/16e>
Trace; c02fe44b <unknown_bootoption+0/110>

Code;  f18aa978 <__crc_generic_file_writev+8679d/1384a7>
00000000 <_EIP>:
Code;  f18aa978 <__crc_generic_file_writev+8679d/1384a7>   <=3D=3D=3D=3D=3D
   0:   89 50 04                  mov    %edx,0x4(%eax)   <=3D=3D=3D=3D=3D
Code;  f18aa97b <__crc_generic_file_writev+867a0/1384a7>
   3:   89 02                     mov    %eax,(%edx)
Code;  f18aa97d <__crc_generic_file_writev+867a2/1384a7>
   5:   c7 41 04 00 02 20 00      movl   $0x200200,0x4(%ecx)
Code;  f18aa984 <__crc_generic_file_writev+867a9/1384a7>
   c:   c7 01 00 01 10 00         movl   $0x100100,(%ecx)
Code;  f18aa98a <__crc_generic_file_writev+867af/1384a7>
  12:   c6 41 00 00               movb   $0x0,0x0(%ecx)

 <0>Kernel panic: Fatal exception in interrupt

1 warning and 1 error issued.  Results may not be reliable.
----------------------------------------------------------------------------

And I don't really know how to read this and how to check whether I wrote=20
everything correct in the kernel panic above.

The kernel panic is absolutely reproducible with both kernels.=20
The controller I am using is builtin in an Dell Inspiron 8200:
0000:02:01.2 FireWire (IEEE 1394): Texas Instruments PCI4451 IEEE-1394 Cont=
roller


I hope I can help, and I very much like your work... Until 2.6.4 I never had
any problems with my firewire drive.

Thanks a lot,
thomas
--=20
thomas@deselaers.de =AB<>=BB JabberID on request =AB<>=BB GPG/PGP key on requ=
est
  =AB< Unless stated otherwise everything I write is just my opinion >=BB





