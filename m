Message-ID: <47483287.7050904@s5r6.in-berlin.de>
Date: Sat, 24 Nov 2007 15:17:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
	<474827CB.6090908@s5r6.in-berlin.de>
In-Reply-To: <474827CB.6090908@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I started testing on a i586 PC with two OHCI 1.1 cards (and temporarily
> an additional OHCI 1.0 CardBus card), kernel 2.6.23 without the patch.

Happened once when unplugging the camera, long after using dvgrab:


BUG: unable to handle kernel paging request at virtual address 01519554
 printing eip:
f8b34112
*pde = 00000000
Oops: 0000 [#1]
PREEMPT SMP
Modules linked in: firewire_ohci firewire_core crc_itu_t sbp2 ieee1394
i915 drm cpufreq_ondemand acpi_cpufreq freq_table snd_pcm_oss
snd_mixer_oss snd_seq_oss snd_seq_midi_event snd_seq snd_seq_device nfsd
exportfs lockd sunrpc coretemp w83627ehf hwmon_vid hwmon sg sd_mod
ehci_hcd yenta_socket rsrc_nonstatic pcmcia_core e1000 uhci_hcd
snd_hda_intel processor rtc usbcore snd_pcm snd_timer snd snd_page_alloc
ata_piix libata
CPU:    1
EIP:    0060:[<f8b34112>]    Not tainted VLI
EFLAGS: 00210286   (2.6.23 #4)
EIP is at fw_iso_context_destroy+0x2/0x10 [firewire_core]
eax: ea0adc00   ebx: 00000008   ecx: 00000000   edx: 01519554
esi: d563d200   edi: e35066bc   ebp: c4655c00   esp: defb7f00
ds: 007b   es: 007b   fs: 00d8  gs: 0000  ss: 0068
Process dcopserver (pid: 23938, ti=defb7000 task=f70960b0 task.ti=defb7000)
Stack: f8b356ba 00000008 00000000 e35066bc c016fc56 00000000 00000000
c679b698
       c2104d40 e35066bc c4655c00 c21dedc0 00000000 c21dedc0 c016cec9
defb7f44
       000001e3 d68ac640 00000005 c01280dc 000002c8 c21dedc0 f70960b0
f7096584
Call Trace:
 [<f8b356ba>] fw_device_op_release+0x2a/0xf0 [firewire_core]
 [<c016fc56>] __fput+0xb6/0x190
 [<c016cec9>] filp_close+0x49/0x80
 [<c01280dc>] put_files_struct+0x9c/0xc0
 [<c0129360>] do_exit+0x140/0x7d0
 [<c01eee2a>] copy_to_user+0x3a/0x70
 [<c013db36>] do_gettimeofday+0x36/0x100
 [<c0129a16>] do_group_exit+0x26/0x70
 [<c010439e>] sysenter_past_esp+0x5f/0x85
 [<c02e0000>] fib_create_info+0x660/0x820
 [<c0192d90>] bio_fs_destructor+0x0/0x10
 =======================
Code: 40 a2 b3 f8 c7 43 14 00 01 10 00 c7 46 04 00 02 20 00 8b 1c 24 8b
74 24 04 83 c4 08 e9 d8 70 7b c7 90 90 90 90 90 90 90 90 8b 10 <8b> 12
ff 52 28 c3 90 8d b4 26 00 00 00 00 83 ec 0c 89 5c 24 04
EIP: [<f8b34112>] fw_iso_context_destroy+0x2/0x10 [firewire_core] SS:ESP
0068:defb7f00
Fixing recursive fault but reboot is needed!

-- 
Stefan Richter
-=====-=-=== =-== ==---
http://arcgraph.de/sr/



