Message-ID: <4AA119A5.9000105@cam.ac.uk>
Date: Fri, 04 Sep 2009 14:44:05 +0100
From: Jonathan Cameron <jic23@cam.ac.uk>
MIME-Version: 1.0
Subject: Ooops with 2.6.31-rc7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All,

I'm pretty low on details for what happened here.
I was bringing libraw1394, libdc1394 and coriander up
to latest releases / tree heads.

Attempting to get images from a camera (in coriander
or our own software) didn't get any, then on closing
(or killing) software got the following oops.  Given
it killed the machine I've only got what it happened
to be logging.  This is repeatable. I'm just building
a 2.6.30.5 kernel with a patch removing dual buffer
support (needed for this machine)

This is repeatable across multiple reboots.

Anyhow, all suggestions welcome for wtf is going
on. 

Original message had a kernel page request at lots of f's
but for some reason that isn't in the log.

Sorry for lack of info, will try and replicate this in
a fashion that allows me to get more info after it happens
and report back.

Anyone seen anything similar?


Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477062] *pde = 01452067 *pte = 00000000
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477072] Modules linked in: nvidia(P) rfcomm l2cap bluetooth ppdev parport_pc lp parport acpi_cpufreq cpufreq_powersave cpufreq_stats cpufreq_conservative cpufreq_userspace ext2 coretemp firewire_sbp2 loop joydev uvcvideo arc4 ecb dell_laptop dcdbas videodev v4l1_compat psmouse evdev serio_raw i2c_i801 iwlagn iwlcore i2c_core iTCO_wdt pcspkr shpchp pci_hotplug snd_hda_codec_idt mac80211 snd_hda_intel cfg80211 snd_hda_codec rfkill snd_hwdep snd_pcm video output snd_seq snd_timer snd_seq_device snd soundcore processor snd_page_alloc wmi intel_agp agpgart ac battery button ext3 jbd mbcache sha256_generic aes_i586 aes_generic cbc dm_crypt dm_mirror dm_region_hash dm_log dm_snapshot dm_mod sg sr_mod cdrom sd_mod crc_t10dif ide_pci_generic piix sdhci_pci sdhci ide_core ata_generic ricoh_mmc ahci ata_piix mmc_core led_class libata scsi_mod firewire_ohci firewire_core crc_itu_t tg3 libphy ehci_hcd uhci_hcd usbcore nls_base thermal fan therm
al_sys
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477150]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477154] Pid: 9, comm: events/0 Tainted: P           (2.6.31-rc7 #1) XPS M1330
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477157] EIP: 0060:[<f7d7f11f>] EFLAGS: 00010282 CPU: 0
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477165] EIP is at ohci_cancel_packet+0x84/0xc1 [firewire_ohci]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477167] EAX: ffffffff EBX: f6c79e3c ECX: 00000011 EDX: f663d000
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477170] ESI: f663d000 EDI: f663d000 EBP: 00000000 ESP: f6c77cdc
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477172]  DS: 007b ES: 007b FS: 00d8 GS: 00e0 SS: 0068
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477179]  00000020 ffffffff 275b7fee f6c79e28 00000000 f663d000 00000000 f7d68841
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477185] <0> f6c77d40 ffc218b0 ffc26000 f663d080 00000246 0000ffc2 f663d030 275b7fee
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477191] <0> f663dd9c f6c77e3c 00000000 f663d000 f7d7f588 f663dd9c 00000246 f663d000
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477214]  [<f7d68841>] ? fw_core_handle_response+0x107/0x13c [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477227]  [<f7d7f588>] ? at_context_transmit+0x214/0x4a1 [firewire_ohci]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477239]  [<f7d6903f>] ? fw_send_request+0x203/0x21d [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477253]  [<f7d68dea>] ? transaction_callback+0x0/0x52 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477267]  [<f7d690f4>] ? fw_run_transaction+0x9b/0xe6 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477281]  [<f7d68dea>] ? transaction_callback+0x0/0x52 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477289]  [<c1018240>] ? smp_apic_timer_interrupt+0x79/0x95
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477294]  [<c1018240>] ? smp_apic_timer_interrupt+0x79/0x95
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477309]  [<f7d68644>] ? transmit_complete_callback+0x0/0xa0 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477313]  [<c1003ef5>] ? apic_timer_interrupt+0x31/0x38
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477328]  [<f7d68dea>] ? transaction_callback+0x0/0x52 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477342]  [<f7d67347>] ? manage_channel+0xc7/0x13d [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477355]  [<f7d67459>] ? fw_iso_resource_manage+0x9c/0x227 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477369]  [<f7d64c14>] ? iso_resource_work+0xe5/0x247 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477375]  [<c104b547>] ? worker_thread+0x147/0x1da
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477388]  [<f7d64b2f>] ? iso_resource_work+0x0/0x247 [firewire_core]
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477393]  [<c104fda7>] ? autoremove_wake_function+0x0/0x4f
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477397]  [<c104b400>] ? worker_thread+0x0/0x1da
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477401]  [<c104fa17>] ? kthread+0x7a/0x7f
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477404]  [<c104f99d>] ? kthread+0x0/0x7f
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477408]  [<c1004107>] ? kernel_thread_helper+0x7/0x10
Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477459] ---[ end trace 68b71c8510d283d4 ]---



