Message-ID: <3F58FA16.5050604@yahoo.com>
From: Chris Rankin <rankincj@yahoo.com>
MIME-Version: 1.0
Subject: [OOPS] Deadlock when using Digital Camera - 2.4.22-SMP
Content-Type: multipart/mixed;
 boundary="------------040001030606040801040600"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep  5 14:04:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------040001030606040801040600
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Linux 2.4.22-SMP, devfs, 1 GB RAM, dual 700 PIII Coppermines
libraw1394-0.10.0
libdc1394-0.9.1
coriander-0.99.3
xawtv-3.88
vloopback 0.90 + effectv patch

Hi,

I am experimenting with my new Firewire webcam (ADS API-203) and I have just 
managed to lockup my desktop. The oops is attached, although I'm not sure how 
reliable it is since the video1394 module must surely have been reloaded at a 
different address since the crash.

Anyway, the circumstances:

I was running coriander over the /dev/video1394/0 device. I had also loaded the 
vloopback module and was trying to export the display to xawtv. This wasn't 
working very well, but I did get some kind of TV-like picture. Then I wondered 
if things would improve if I asked coriander to use the /dev/raw1394 device 
instead. However, the computer froze as soon as I changed the device name on 
coriander's Receive/Services tab. I then rebooted and salvaged the oops off the 
serial console.

The last few kernel messages before the lockup were:
video1394_0: iso context 0 listen on channel 0
video1394_0: Iso context 0 stop talking on channel 0
mask: 0000000000000001 usage: 0000000000000000
video1394_0: Iso receive DMA: 10 buffers of size 155648 allocated for a frame 
size 153600, each with 39 prgs
video1394_0: iso context 0 listen on channel 0
video1394_0: Iso context 0 stop talking on channel 0
NMI Watchdog detected LOCKUP on CPU1, eip f8941382, registers:
CPU:    1

Everything seems fine so long as I use the /dev/video1394 device, though.

Cheers,
Chris

--------------040001030606040801040600
Content-Type: text/plain;
 name="VIDEO-KSYMOOPS"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="VIDEO-KSYMOOPS"

ksymoops 2.4.9 on i686 2.4.22.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.4.22/ (default)
     -m /boot/System.map-2.4.22 (specified)

NMI Watchdog detected LOCKUP on CPU1, eip f8941382, registers:
CPU:    1
EIP:    0010:[<f8941382>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00000086
eax: 00000c94   ebx: f8941d78   ecx: f7650000   edx: f7650000
esi: 00000284   edi: f474f000   ebp: 00000284   esp: f593bdbc
ds: 0018   es: 0018   ss: 0018
Process setiathome (pid: 8924, stackpage=f593b000)
Stack: dcd9b8a0 00000020 00000002 d5d2b6ac 0000001f 00000001 00000000 00000000 
       00000083 f593bde0 f593bde0 f8941d78 00000000 f474f000 00000284 f88661d9 
       f7650000 00000000 f474f000 00000284 f76520a4 ecd80fd0 f474f288 ecd80fd0 
Call Trace:    [<f8941d78>] [<f88661d9>] [<f887330b>] [<c01566af>] [<c015673d>]
  [<c011ca96>] [<f8872879>] [<c01247c7>] [<c0124629>] [<c010b0b9>] [<c010dbf8>]
Code: 80 3d a8 1c 94 f8 00 f3 90 7e f5 e9 15 c1 ff ff 80 3d a8 1c 


>>EIP; f8941382 <[input]__kstrtab_input_event+24b1/a18f>   <=====

>>ebx; f8941d78 <[input]__kstrtab_input_event+2ea7/a18f>
>>ecx; f7650000 <_end+372f22d0/384ed330>
>>edx; f7650000 <_end+372f22d0/384ed330>
>>edi; f474f000 <_end+343f12d0/384ed330>
>>esp; f593bdbc <_end+355de08c/384ed330>

Trace; f8941d78 <[input]__kstrtab_input_event+2ea7/a18f>
Trace; f88661d9 <[ieee1394]highlevel_iso_receive+79/80>
Trace; f887330b <[ohci1394]dma_rcv_tasklet+21b/440>
Trace; c01566af <send_sigio_to_task+ff/120>
Trace; c015673d <send_sigio+6d/d0>
Trace; c011ca96 <wake_up_process+16/20>
Trace; f8872879 <[ohci1394]ohci_schedule_iso_tasklets+79/a0>
Trace; c01247c7 <tasklet_action+67/a0>
Trace; c0124629 <do_softirq+d9/e0>
Trace; c010b0b9 <do_IRQ+e9/f0>
Trace; c010dbf8 <call_do_IRQ+5/d>

Code;  f8941382 <[input]__kstrtab_input_event+24b1/a18f>
00000000 <_EIP>:
Code;  f8941382 <[input]__kstrtab_input_event+24b1/a18f>   <=====
   0:   80 3d a8 1c 94 f8 00      cmpb   $0x0,0xf8941ca8   <=====
Code;  f8941389 <[input]__kstrtab_input_event+24b8/a18f>
   7:   f3 90                     repz nop 
Code;  f894138b <[input]__kstrtab_input_event+24ba/a18f>
   9:   7e f5                     jle    0 <_EIP>
Code;  f894138d <[input]__kstrtab_input_event+24bc/a18f>
   b:   e9 15 c1 ff ff            jmp    ffffc125 <_EIP+0xffffc125>
Code;  f8941392 <[input]__kstrtab_input_event+24c1/a18f>
  10:   80 3d a8 1c 00 00 00      cmpb   $0x0,0x1ca8


--------------040001030606040801040600--




