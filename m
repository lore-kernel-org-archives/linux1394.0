Message-ID: <43C14ECB.6070200@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Kernel oops on ieee1394
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  8 09:42:01 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi all,

I'm experiencing kernel oops with the ieee1394 drivers, when doing 2 iso 
xmit's and 2 iso receives, each with a separate context (no multichannel 
receive).

dmesg output below.

Does anybody have an idea what this is about?

Pieter

pp: This happened on a RT patched kernel, I don't know if this is relevant.



BUG: Unable to handle kernel paging request at virtual address 43c148bd
 printing eip:
43c148bd
*pde = 00000000
Oops: 0000 [#1]
PREEMPT
Modules linked in: parport_pc(U) lp(U) parport(U) autofs4(U) sunrpc(U) 
nls_utf8(U) ntfs(U) dm_mod(U) video(U) container(U) button(U) battery(U) 
ac(U) nvidia(U) raw1394(U) dv1394(U) ipv6(U) ohci1394(U) ieee1394(U) 
yealink(U) ohci_hcd(U) ehci_hcd(U) i2c_nforce2(U) i2c_core(U) shpchp(U) 
snd_intel8x0(U) snd_ac97_codec(U) snd_ac97_bus(U) snd_seq_dummy(U) 
snd_seq_oss(U) snd_seq_midi_event(U) snd_seq(U) snd_seq_device(U) 
snd_pcm_oss(U) snd_mixer_oss(U) snd_pcm(U) snd_timer(U) snd(U) 
soundcore(U) snd_page_alloc(U) forcedeth(U) floppy(U) sata_nv(U) ext3(U) 
jbd(U) sata_sil(U) libata(U) 3w_xxxx(U) sd_mod(U) scsi_mod(U)
CPU:    0
EIP:    0060:[<43c148bd>]    Tainted: P      VLI
EFLAGS: 00010206   (2.6.14-0.10.rrt.rhfc4.ccrma)
EIP is at 0x43c148bd
eax: f570fc00   ebx: f570fc00   ecx: 00000000   edx: 43c148bd
esi: 00000000   edi: f7e88000   ebp: 00000020   esp: f7e89f7c
ds: 007b   es: 007b   ss: 0068   preempt: 00000001
Process softirq-tasklet (pid: 7, threadinfo=f7e88000 task=f7e85100 
stack_left=8008 worst_left=-1)
Stack: f8a8977a 00000000 e15d9574 c0125e03 c0125e2f 00000060 00000292 
f7e88000
       f7e88000 c012602b 00000007 00000001 f7e89fb8 ffffffdf c047acdc 
00000001
       fffffffc c18f7f0c c047acdc c0125f70 c01352e4 ffffffff ffffffff 
c0135240
Call Trace:
 [<f8a8977a>] hpsb_iso_wake+0x2a/0x30 [ieee1394] (4)
 [<c0125e03>] tasklet_action+0x33/0x90 (12)
 [<c0125e2f>] tasklet_action+0x5f/0x90 (4)
 [<c012602b>] ksoftirqd+0xbb/0x120 (20)
 [<c0125f70>] ksoftirqd+0x0/0x120 (40)
 [<c01352e4>] kthread+0xa4/0xb0 (4)
 [<c0135240>] kthread+0x0/0xb0 (12)
 [<c01013e9>] kernel_thread_helper+0x5/0xc (16)
Code:  Bad EIP value.




