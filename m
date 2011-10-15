Date: Sat, 15 Oct 2011 17:15:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: fix isochronous DMA synchronization
Message-ID: <20111015171523.434f47c8@stein>
In-Reply-To: <4E920ABE.8070100@ladisch.de>
References: <4DC960B2.40406@ladisch.de> <20110510203826.17d1ad91@stein>
	<4DCAAEFF.8060907@ladisch.de> <20110517223618.43633eee@stein>
	<4DD36B16.6040802@ladisch.de> <4E920ABE.8070100@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 09 Clemens Ladisch wrote:
> Add the dma_sync_single_* calls necessary to ensure proper cache
> synchronization for isochronous data buffers on non-coherent
> architectures.

Finally got around to try it.  Kaffeine dials into a firedtv:

------------[ cut here ]------------
WARNING: at lib/dma-debug.c:911 check_sync+0xce/0x446()
Hardware name: System Product Name
firewire_ohci 0000:04:00.0: DMA-API: device driver tries to sync DMA memory it has not allocated [device address=0x00000000cedaa400] [size=1024 bytes]
Modules linked in: firewire_sbp2 firedtv dvb_core firewire_ohci firewire_core crc_itu_t cpufreq_ondemand powernow_k8 freq_table mperf snd_seq_oss snd_seq_midi_event snd_seq snd_seq_device snd_pcm_oss snd_mixer_oss nfsd lockd sunrpc it87 hwmon_vid ext4 jbd2 crc16 sr_mod cdrom snd_hda_codec_realtek snd_hda_intel yenta_socket sg pata_atiixp snd_hda_codec pcmcia_core r8169 pcmcia_rsrc snd_pcm k10temp snd_timer mii snd snd_page_alloc processor
Pid: 5568, comm: kdvb-ad-0-fe-0 Not tainted 3.1.0-rc9 #7
Call Trace:
 [<ffffffff8102d588>] warn_slowpath_common+0x80/0x98
 [<ffffffff8102d634>] warn_slowpath_fmt+0x41/0x43
 [<ffffffff811326a5>] check_sync+0xce/0x446
 [<ffffffff81132ad9>] debug_dma_sync_single_for_device+0x39/0x3b
 [<ffffffffa01d6e6a>] ohci_queue_iso+0x4f3/0x77d [firewire_ohci]
 [<ffffffff811325c8>] ? debug_dma_map_page+0x105/0x114
 [<ffffffffa01c2977>] fw_iso_context_queue+0xd/0xf [firewire_core]
 [<ffffffffa021bd12>] queue_iso+0x40/0x42 [firedtv]
 [<ffffffffa021bf92>] fdtv_start_iso+0xfd/0x167 [firedtv]
 [<ffffffffa021b6e7>] fdtv_dvb_init+0x4b/0x56 [firedtv]
 [<ffffffffa01e7374>] dvb_frontend_init+0x46/0x86 [dvb_core]
 [<ffffffffa01e87d1>] dvb_frontend_thread+0x81/0x540 [dvb_core]
 [<ffffffff81029b89>] ? default_wake_function+0xd/0xf
 [<ffffffff810225c4>] ? __wake_up_common+0x49/0x7f
 [<ffffffffa01e8750>] ? dvb_frontend_reinitialise+0x23/0x23 [dvb_core]
 [<ffffffffa01e8750>] ? dvb_frontend_reinitialise+0x23/0x23 [dvb_core]
 [<ffffffff81043a2b>] kthread+0x7d/0x85
 [<ffffffff81336034>] kernel_thread_helper+0x4/0x10
 [<ffffffff810439ae>] ? kthread_worker_fn+0x112/0x112
 [<ffffffff81336030>] ? gs_change+0xb/0xb
---[ end trace dcfff57b7d92289f ]---

After that I tried:
  - kino showing live video from a camcorder,
  - arecord recording from iSight,
  - coriander showing video from iSight.
Those did not trigger a warning, neither didn't a second.  Not sure if
the other code paths are not affected or whether DMA debugging turns
itself off after first alarm like lockdep... would it?  (I could reboot
and test in a different order...  I can look further into it next week
unless it is already obvious to you what is going on.)
-- 
Stefan Richter
-=====-==-== =-=- -====
http://arcgraph.de/sr/



