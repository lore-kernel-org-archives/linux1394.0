From: Hans-Peter Bock <Hans-Peter.Bock@isw.uni-stuttgart.de>
Subject: Oops in sbp2scsi when unplugging firewirecable
Message-ID: <20050420113831.GB11551@isw.uni-stuttgart.de>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="t0UkRYy7tHLRMCai"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 20 04:39:27 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--t0UkRYy7tHLRMCai
Content-Type: multipart/mixed; boundary="V0207lvV8h4k8FAm"
Content-Disposition: inline

--V0207lvV8h4k8FAm
Content-Type: text/plain; charset="iso-8859-15"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello,

beeing curious about what would happen, if I unplug the firewire cable of a=
 hard disk in use, I did that and got a kernel oops.

The hard disk was one out of two in a RAID1 array. The filesystem on the ar=
ray does still work, but the kernel did not notice, that the drive sdc is n=
ot available any longer. It also still tries to recover md1, but the speed =
is decreasing constantly (what is understandable since sdc is no longer ava=
ilable).

Personalities : [raid1] [raid5] [raid6]
md3 : active raid1 sdc8[0] sda8[1]
      39061952 blocks [2/2] [UU]

md2 : active raid1 sdc6[2] sda7[0]
      39061952 blocks [2/1] [U_]
        resync=3DDELAYED
md1 : active raid1 sdc7[2] sda6[0]
      39061952 blocks [2/1] [U_]
      [=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>.......]  recovery =3D 65.4%=
 (25574528/39061952) finish=3D377.6min speed=3D595K/sec
md0 : active raid1 sdc5[1] sda5[0]
      39061888 blocks [2/2] [UU]


I'll attach a part of the output of dmesg and the whole output of ksymoops =
to this email. The kenel, which was used for this test, was 2.6.11 from ker=
nel.org.


Best regards, Hans-Peter
--=20
(=B0< Hans-Peter Bock, Dipl.-Ing., http://www.isw.uni-stuttgart.de/ >=B0)
(/) ISW - Universit=E4t Stuttgart, Seidenstra=DFe 36, 70174 Stuttgart (\)

--V0207lvV8h4k8FAm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2scsi.dmesg"
Content-Transfer-Encoding: quoted-printable

ieee1394: unsolicited response packet received - no tlabel match
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-02:1023 -> 0-01:1023
ieee1394: Reconnected to SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00d04b43e029105c]
ieee1394: sbp2: aborting sbp2 command
cdb[0]=3D0x2a 2a 00 0c 5c a1 bd 00 00 80 00
Unable to handle kernel NULL pointer dereference at virtual address 00000001
 printing eip:
e18bf34a
*pde =3D 00000000
Oops: 0000 [#1]
PREEMPT=20
Modules linked in: snd_mixer_oss joydev ehci_hcd ohci_hcd snd_intel8x0m 825=
0_pci 8250 serial_core sis_agp aes_i586 eth1394 msr usbmouse microcode cpui=
d smbfs msdos fat sd_mod sg usb_storage usbcore video1394 sbp2 scsi_mod raw=
1394 ohci1394 ieee1394 lp parport radeon drm agpgart
CPU:    0
EIP:    0060:[<e18bf34a>]    Not tainted VLI
EFLAGS: 00010017   (2.6.11)=20
EIP is at sbp2util_find_command_for_SCpnt+0x2a/0x90 [sbp2]
eax: 00000001   ebx: 00000001   ecx: dd954000   edx: dddb9d08
esi: 00000082   edi: ddded200   ebp: dd955fac   esp: dd955f48
ds: 007b   es: 007b   ss: 0068
Process scsi_eh_1 (pid: 3679, threadinfo=3Ddd954000 task=3Dddd2aa40)
Stack: ddded200 dddb9c80 dd955fb4 e18c1ad1 dddb9c80 ddded200 dd954000 00000=
202=20
       e18dc6e4 ddded200 ddded200 ddf14e18 dd955fb4 e18dc82a ddded200 dd954=
000=20
       d8f36a30 dd954000 00000286 dd955fac e18dd437 dd955fb4 dd955fac df7aa=
1a8=20
Call Trace:
 [<e18c1ad1>] sbp2scsi_abort+0x41/0xb0 [sbp2]
 [<e18dc6e4>] scsi_try_to_abort_cmd+0x54/0x80 [scsi_mod]
 [<e18dc82a>] scsi_eh_abort_cmds+0x4a/0x80 [scsi_mod]
 [<e18dd437>] scsi_unjam_host+0xa7/0xd0 [scsi_mod]
 [<e18dd4ff>] scsi_error_handler+0x9f/0xd0 [scsi_mod]
 [<e18dd460>] scsi_error_handler+0x0/0xd0 [scsi_mod]
 [<c01012fd>] kernel_thread_helper+0x5/0x18
Code: 00 57 56 53 8b 44 24 10 8b 7c 24 14 9c 5e fa b9 00 e0 ff ff 21 e1 ff =
41 14 8d 90 88 00 00 00 8b 80 88 00 00 00 39 d0 74 2c 89 c3 <8b> 00 0f 18 0=
0 90 39 d3 74 20 8d b6 00 00 00 00 8d bf 00 00 00=20
 <6>note: scsi_eh_1[3679] exited with preempt_count 2

--V0207lvV8h4k8FAm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2scsi.oops"
Content-Transfer-Encoding: quoted-printable

ksymoops 2.4.9 on i686 2.6.11.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.6.11/ (default)
     -m /boot/System.map-2.6.11 (default)

Warning: You did not tell me where to find symbol information.  I will
assume that the log matches the kernel and modules that are running
right now and I'll use the default options above for symbol resolution.
If the current kernel and/or modules do not match the log, you can get
more accurate output by telling me the kernel version and where to find
map, modules, ksyms etc.  ksymoops -h explains the options.

Error (regular_file): read_ksyms stat /proc/ksyms failed
No modules in ksyms, skipping objects
No ksyms, skipping lsmod
Unable to handle kernel NULL pointer dereference at virtual address 00000001
e18bf34a
*pde =3D 00000000
Oops: 0000 [#1]
CPU:    0
EIP:    0060:[<e18bf34a>]    Not tainted VLI
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010017   (2.6.11)=20
eax: 00000001   ebx: 00000001   ecx: dd954000   edx: dddb9d08
esi: 00000082   edi: ddded200   ebp: dd955fac   esp: dd955f48
ds: 007b   es: 007b   ss: 0068
Stack: ddded200 dddb9c80 dd955fb4 e18c1ad1 dddb9c80 ddded200 dd954000 00000=
202=20
       e18dc6e4 ddded200 ddded200 ddf14e18 dd955fb4 e18dc82a ddded200 dd954=
000=20
       d8f36a30 dd954000 00000286 dd955fac e18dd437 dd955fb4 dd955fac df7aa=
1a8=20
Call Trace:
 [<e18c1ad1>] sbp2scsi_abort+0x41/0xb0 [sbp2]
 [<e18dc6e4>] scsi_try_to_abort_cmd+0x54/0x80 [scsi_mod]
 [<e18dc82a>] scsi_eh_abort_cmds+0x4a/0x80 [scsi_mod]
 [<e18dd437>] scsi_unjam_host+0xa7/0xd0 [scsi_mod]
 [<e18dd4ff>] scsi_error_handler+0x9f/0xd0 [scsi_mod]
 [<e18dd460>] scsi_error_handler+0x0/0xd0 [scsi_mod]
 [<c01012fd>] kernel_thread_helper+0x5/0x18
Code: 00 57 56 53 8b 44 24 10 8b 7c 24 14 9c 5e fa b9 00 e0 ff ff 21 e1 ff =
41 14 8d 90 88 00 00 00 8b 80 88 00 00 00 39 d0 74 2c 89 c3 <8b> 00 0f 18 0=
0 90 39 d3 74 20 8d b6 00 00 00 00 8d bf 00 00 00=20


>>EIP; e18bf34a <pg0+212f434a/3fa33400>   <=3D=3D=3D=3D=3D

>>ecx; dd954000 <pg0+1d389000/3fa33400>
>>edx; dddb9d08 <pg0+1d7eed08/3fa33400>
>>edi; ddded200 <pg0+1d822200/3fa33400>
>>ebp; dd955fac <pg0+1d38afac/3fa33400>
>>esp; dd955f48 <pg0+1d38af48/3fa33400>

Trace; e18c1ad1 <pg0+212f6ad1/3fa33400>
Trace; e18dc6e4 <pg0+213116e4/3fa33400>
Trace; e18dc82a <pg0+2131182a/3fa33400>
Trace; e18dd437 <pg0+21312437/3fa33400>
Trace; e18dd4ff <pg0+213124ff/3fa33400>
Trace; e18dd460 <pg0+21312460/3fa33400>
Trace; c01012fd <kernel_thread_helper+5/18>

This architecture has variable length instructions, decoding before eip
is unreliable, take these instructions with a pinch of salt.

Code;  e18bf31f <pg0+212f431f/3fa33400>
00000000 <_EIP>:
Code;  e18bf31f <pg0+212f431f/3fa33400>
   0:   00 57 56                  add    %dl,0x56(%edi)
Code;  e18bf322 <pg0+212f4322/3fa33400>
   3:   53                        push   %ebx
Code;  e18bf323 <pg0+212f4323/3fa33400>
   4:   8b 44 24 10               mov    0x10(%esp),%eax
Code;  e18bf327 <pg0+212f4327/3fa33400>
   8:   8b 7c 24 14               mov    0x14(%esp),%edi
Code;  e18bf32b <pg0+212f432b/3fa33400>
   c:   9c                        pushf =20
Code;  e18bf32c <pg0+212f432c/3fa33400>
   d:   5e                        pop    %esi
Code;  e18bf32d <pg0+212f432d/3fa33400>
   e:   fa                        cli   =20
Code;  e18bf32e <pg0+212f432e/3fa33400>
   f:   b9 00 e0 ff ff            mov    $0xffffe000,%ecx
Code;  e18bf333 <pg0+212f4333/3fa33400>
  14:   21 e1                     and    %esp,%ecx
Code;  e18bf335 <pg0+212f4335/3fa33400>
  16:   ff 41 14                  incl   0x14(%ecx)
Code;  e18bf338 <pg0+212f4338/3fa33400>
  19:   8d 90 88 00 00 00         lea    0x88(%eax),%edx
Code;  e18bf33e <pg0+212f433e/3fa33400>
  1f:   8b 80 88 00 00 00         mov    0x88(%eax),%eax
Code;  e18bf344 <pg0+212f4344/3fa33400>
  25:   39 d0                     cmp    %edx,%eax
Code;  e18bf346 <pg0+212f4346/3fa33400>
  27:   74 2c                     je     55 <_EIP+0x55>
Code;  e18bf348 <pg0+212f4348/3fa33400>
  29:   89 c3                     mov    %eax,%ebx

This decode from eip onwards should be reliable

Code;  e18bf34a <pg0+212f434a/3fa33400>
00000000 <_EIP>:
Code;  e18bf34a <pg0+212f434a/3fa33400>   <=3D=3D=3D=3D=3D
   0:   8b 00                     mov    (%eax),%eax   <=3D=3D=3D=3D=3D
Code;  e18bf34c <pg0+212f434c/3fa33400>
   2:   0f 18 00                  prefetchnta (%eax)
Code;  e18bf34f <pg0+212f434f/3fa33400>
   5:   90                        nop   =20
Code;  e18bf350 <pg0+212f4350/3fa33400>
   6:   39 d3                     cmp    %edx,%ebx
Code;  e18bf352 <pg0+212f4352/3fa33400>
   8:   74 20                     je     2a <_EIP+0x2a>
Code;  e18bf354 <pg0+212f4354/3fa33400>
   a:   8d b6 00 00 00 00         lea    0x0(%esi),%esi
Code;  e18bf35a <pg0+212f435a/3fa33400>
  10:   8d                        .byte 0x8d
Code;  e18bf35b <pg0+212f435b/3fa33400>
  11:   bf                        .byte 0xbf
Code;  e18bf35c <pg0+212f435c/3fa33400>
  12:   00 00                     add    %al,(%eax)


1 warning and 1 error issued.  Results may not be reliable.

--V0207lvV8h4k8FAm--

--t0UkRYy7tHLRMCai
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQEVAwUBQmY/N1sH0RM0g3luAQKJ2wf9H0wM4Kk55nG8qTvuRmnfESQuDmPg7v5M
2n6lZ3vC0LOPm90k+SY2M1QSmFBy5T44GcOXoEFYX2mF7+ig2HLbevt3ex+2zXKO
1qbvxDw+BqOjNZG8BndYGNVBdzJBuwMsUjG0VSw4Fs/C3ZZtKL11PJLas2fINDgh
SRcVjpfJ7gwk7uPUxz0L/pijSG8UFvow2tgFhKUmdb4SNoZwcfiynsa7bi042flB
crtFuHpDHhxqxvWerrNyYxl4L41NL7FupotQZoA6Txjs/+Ig3FI5t2tR/HmSWV/i
EtT2Zwzf0gqls1WNaoyVpmaN51RgLL2TNigeGsTLaBQrsiG1g93Org==
=UvUL
-----END PGP SIGNATURE-----

--t0UkRYy7tHLRMCai--



