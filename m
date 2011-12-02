Date: Fri, 2 Dec 2011 16:29:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [BUG] Firewire nonfunctional after suspend on dell Latitude XT3
Message-ID: <20111202162947.078c3c35@stein>
In-Reply-To: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
References: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ming Lei <tom.leiming@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 02 Ming Lei wrote:
> On 3.2 -rc2,  firewire HDD. can't be recognized on our test machine after
> system sleep, and the below failure messages were dumped:
> 
> [  372.989761] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net

This "register access failure" interrupt is a cop-out that was added in
version 1.1 of the OHCI-1394 specification.

There is a range of registers that the driver may only access as long as
SCLK (clock signal from the 1394 phy) is present; otherwise the results are
undefined.  The v1.1 version of the spec goes on to say:

"In the normal operation of some systems, the SCLK clock signal from the PHY
might not be active at all times when HCControl.LPS is set to 1. Software
shall verify accesses to the Open HCI registers listed above against
IntEvent.regAccessFail to guarantee successful completion."

We don't implement this yet.  It affects quite a list of registers, and not
all the respective registers will be accessed in a path that could handle
missing SCLK.  Not to mention that the extra register reads will not be
nice to have in hot paths and that sclk-domain-register access +
reg-access-fail check will need to be put together into a lock-protected
section.

BTW, there slipped a small omission past the editors of the spec.  It should
in fact read "In the normal operation of some bogus, utterly broken systems".

However, my hope is that at least some of the controllers that are now known
to show these "register access failure" only need the reg-access-fail check
immediately after LPS was switched on by the driver, not later.

> [  373.005783] firewire_core: skipped bus generations, destroying all nodes

This is normal after a suspend--resume cycle and not a problem.  We should
remove this message perhaps and instead have users enable firewire-ohci's
verbose debug feature when we want to check for this kind of events.

> For detailed information about the bug, please see the link[1].
> 
> Any tests or further information about the issue, please feel free to let me
> know and I'd like to do and provide it.
> 
> 
> [1], https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688/comments/4
> 
> 
> thanks,

For the list:

There is a kernel log attached at [1] but it appears to be from a session
(bootup, then a suspend--resume cycle) where no device was attached to the
FireWire bus.

Tail of the log:

[    2.476764] sdhci: Secure Digital Host Controller Interface driver
[    2.476767] sdhci: Copyright(c) Pierre Ossman
[    2.477017] sdhci-pci 0000:09:00.1: SDHCI controller found [1217:8321] (rev 5)
[    2.477037] sdhci-pci 0000:09:00.1: PCI INT B -> GSI 18 (level, low) -> IRQ 18
[    2.477069] sdhci-pci 0000:09:00.1: Invalid iomem size. You may experience problems.
[    2.477104] sdhci-pci 0000:09:00.1: setting latency timer to 64
[    2.477128] mmc0: no vmmc regulator found
[    2.477159] Registered led device: mmc0::
[    2.478194] mmc0: SDHCI controller on PCI [0000:09:00.1] using DMA
[    2.482644] firewire_ohci 0000:09:00.0: PCI INT A -> GSI 17 (level, low) -> IRQ 17
[    2.482653] firewire_ohci 0000:09:00.0: setting latency timer to 64
[    2.535462] firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
[    2.648927] e1000e 0000:00:19.0: eth0: (PCI Express:2.5GT/s:Width x1) bc:30:5b:fb:c8:db
[    2.648930] e1000e 0000:00:19.0: eth0: Intel(R) PRO/1000 Network Connection
[    2.648981] e1000e 0000:00:19.0: eth0: MAC: 10, PHY: 11, PBA No: B041FF-0FF
[    2.649033] ahci 0000:00:1f.2: version 3.0
[    2.649047] ahci 0000:00:1f.2: PCI INT C -> GSI 18 (level, low) -> IRQ 18
[    2.649103] ahci 0000:00:1f.2: irq 41 for MSI/MSI-X
[    2.649131] ahci: SSS flag set, parallel bus scan disabled
[    2.663261] ahci 0000:00:1f.2: AHCI 0001.0300 32 slots 6 ports 6 Gbps 0x3b impl RAID mode
[    2.663265] ahci 0000:00:1f.2: flags: 64bit ncq sntf stag pm led clo pio slum part ems sxs apst 
[    2.663269] ahci 0000:00:1f.2: setting latency timer to 64
[    2.695757] scsi0 : ahci
[    2.695877] scsi1 : ahci
[    2.695982] scsi2 : ahci
[    2.696086] scsi3 : ahci
[    2.696191] scsi4 : ahci
[    2.696295] scsi5 : ahci
[    2.703206] usb 1-1: new high-speed USB device number 2 using ehci_hcd
[    2.735124] Refined TSC clocksource calibration: 2494.333 MHz.
[    2.735151] Switching to clocksource tsc
[    2.835967] hub 1-1:1.0: USB hub found
[    2.836058] hub 1-1:1.0: 6 ports detected
[    2.946872] usb 2-1: new high-speed USB device number 2 using ehci_hcd
[    3.034875] firewire_core: created device fw0: GUID 0326ee81314fc000, S400
[    3.079525] hub 2-1:1.0: USB hub found
[    3.079618] hub 2-1:1.0: 8 ports detected

[...no further firewire messages in the next thirty seconds...]

[   31.481867] eth0: no IPv6 routers present
[   31.761788] init: plymouth-stop pre-start process (1537) terminated with status 1
[   32.283346] EXT4-fs (sda1): re-mounted. Opts: errors=remount-ro,commit=0
[   33.148529] Bluetooth: HIDP (Human Interface Emulation) ver 1.2
[  367.345763] PM: Syncing filesystems ... done.
[  367.360719] PM: Preparing system for mem sleep
[  367.505161] Freezing user space processes ... (elapsed 0.01 seconds) done.
[  367.518046] Freezing remaining freezable tasks ... (elapsed 0.01 seconds) done.
[  367.534033] PM: Entering mem sleep
[  367.534161] Suspending console(s) (use no_console_suspend to debug)
[  367.534378] sd 0:0:0:0: [sda] Synchronizing SCSI cache
[  367.534778] sd 0:0:0:0: [sda] Stopping disk
[  367.550088] ------------[ cut here ]------------
[  367.550100] WARNING: at /home/apw/COD/linux/drivers/pci/pci-driver.c:607 pci_has_legacy_pm_support+0x32/0x60()
[  367.550103] Hardware name: Latitude XT3
[  367.550105] Modules linked in: hidp rfcomm bnep snd_hda_codec_hdmi snd_hda_codec_idt binfmt_misc snd_hda_intel snd_hda_codec snd_hwdep snd_pcm snd_seq_midi snd_rawmidi snd_seq_midi_event snd_seq snd_timer snd_seq_device snd soundcore snd_page_alloc cdc_acm cdc_wdm cdc_ncm usbnet joydev btusb i915 drm_kms_helper drm i2c_algo_bit dell_laptop lp dcdbas ppdev mei(C) bluetooth hid_ntrig psmouse dell_wmi serio_raw sparse_keymap video uvcvideo videodev parport_pc wmi parport usbhid hid ahci firewire_ohci libahci sdhci_pci sdhci firewire_core crc_itu_t e1000e
[  367.550151] Pid: 2583, comm: kworker/u:0 Tainted: G         C   3.2.0-030200rc2-generic #201111151435
[  367.550153] Call Trace:
[  367.550160]  [<c10478d2>] warn_slowpath_common+0x72/0xa0
[  367.550164]  [<c12c3272>] ? pci_has_legacy_pm_support+0x32/0x60
[  367.550168]  [<c12c3272>] ? pci_has_legacy_pm_support+0x32/0x60
[  367.550172]  [<c1047922>] warn_slowpath_null+0x22/0x30
[  367.550175]  [<c12c3272>] pci_has_legacy_pm_support+0x32/0x60
[  367.550180]  [<c12c3a8c>] pci_pm_suspend+0x2c/0xf0
[  367.550184]  [<c12c3a60>] ? pci_pm_freeze+0xa0/0xa0
[  367.550189]  [<c136c249>] pm_op+0x189/0x1e0
[  367.550193]  [<c1026f48>] ? default_spin_lock_flags+0x8/0x10
[  367.550198]  [<c154513f>] ? _raw_spin_lock_irqsave+0x2f/0x50
[  367.550203]  [<c136c7ee>] __device_suspend+0x9e/0x190
[  367.550208]  [<c136d26f>] async_suspend+0x1f/0x90
[  367.550214]  [<c106ddbb>] async_run_entry_fn+0x6b/0x170
[  367.550220]  [<c106017e>] process_one_work+0x10e/0x3b0
[  367.550222]  [<c1062232>] ? maybe_create_worker+0xd2/0xe0
[  367.550226]  [<c106dd50>] ? async_schedule+0x20/0x20
[  367.550229]  [<c1062490>] worker_thread+0x140/0x3b0
[  367.550233]  [<c1062350>] ? manage_workers+0x110/0x110
[  367.550239]  [<c1066674>] kthread+0x74/0x80
[  367.550244]  [<c1066600>] ? kthread_worker_fn+0x160/0x160
[  367.550249]  [<c154c57e>] kernel_thread_helper+0x6/0x10
[  367.550251] ---[ end trace b4512c47257ab9e4 ]---
[  367.550398] ACPI handle has no context!
[  367.551371] ACPI handle has no context!
[  367.551388] sdhci-pci 0000:09:00.1: PCI INT B disabled
[  367.551400] ACPI handle has no context!
[  367.582024] ehci_hcd 0000:00:1d.0: PCI INT A disabled
[  367.582037] ehci_hcd 0000:00:1a.0: PCI INT A disabled
[  367.757980] snd_hda_intel 0000:00:1b.0: PCI INT A disabled
[  367.762833] e1000e 0000:00:19.0: PCI INT A disabled
[  367.762913] e1000e 0000:00:19.0: PME# enabled
[  367.763608] e1000e 0000:00:19.0: wake-up capability enabled by ACPI
[  367.809976] PM: suspend of devices complete after 275.909 msecs
[  367.809985] PM: suspend devices took 0.276 seconds
[  367.809988] suspend debug: Waiting for 5 seconds.
[  372.764894] ehci_hcd 0000:00:1a.0: PCI INT A -> GSI 16 (level, low) -> IRQ 16
[  372.764901] ehci_hcd 0000:00:1a.0: setting latency timer to 64
[  372.764910] mei 0000:00:16.0: irq 40 for MSI/MSI-X
[  372.765108] ehci_hcd 0000:00:1d.0: PCI INT A -> GSI 17 (level, low) -> IRQ 17
[  372.765121] ehci_hcd 0000:00:1d.0: setting latency timer to 64
[  372.777880] i915 0000:00:02.0: BAR 0: set to [mem 0xe0c00000-0xe0ffffff 64bit] (PCI address [0xe0c00000-0xe0ffffff])
[  372.777895] snd_hda_intel 0000:00:1b.0: BAR 0: set to [mem 0xe1c60000-0xe1c63fff 64bit] (PCI address [0xe1c60000-0xe1c63fff])
[  372.777911] i915 0000:00:02.0: BAR 2: set to [mem 0xd0000000-0xdfffffff 64bit pref] (PCI address [0xd0000000-0xdfffffff])
[  372.777936] e1000e 0000:00:19.0: BAR 0: set to [mem 0xe1c00000-0xe1c1ffff] (PCI address [0xe1c00000-0xe1c1ffff])
[  372.777938] i915 0000:00:02.0: BAR 4: set to [io  0x3000-0x303f] (PCI address [0x3000-0x303f])
[  372.777942] e1000e 0000:00:19.0: BAR 1: set to [mem 0xe1c80000-0xe1c80fff] (PCI address [0xe1c80000-0xe1c80fff])
[  372.777947] e1000e 0000:00:19.0: BAR 2: set to [io  0x3080-0x309f] (PCI address [0x3080-0x309f])
[  372.782015] snd_hda_intel 0000:00:1b.0: restoring config space at offset 0xf (was 0x100, writing 0x103)
[  372.782068] ahci 0000:00:1f.2: restoring config space at offset 0x1 (was 0x2b00403, writing 0x2b00407)
[  372.782078] i915 0000:00:02.0: restoring config space at offset 0x1 (was 0x900403, writing 0x900407)
[  372.782081] snd_hda_intel 0000:00:1b.0: restoring config space at offset 0x3 (was 0x0, writing 0x10)
[  372.782096] snd_hda_intel 0000:00:1b.0: restoring config space at offset 0x1 (was 0x100000, writing 0x100002)
[  372.782102] e1000e 0000:00:19.0: restoring config space at offset 0xf (was 0x100, writing 0x105)
[  372.782157] e1000e 0000:00:19.0: restoring config space at offset 0x1 (was 0x100000, writing 0x100007)
[  372.785868] firewire_ohci 0000:09:00.0: BAR 0: set to [mem 0xe1a30000-0xe1a30fff] (PCI address [0xe1a30000-0xe1a30fff])
[  372.785904] sdhci-pci 0000:09:00.1: BAR 0: set to [mem 0xe1a20000-0xe1a201ff] (PCI address [0xe1a20000-0xe1a201ff])
[  372.785994] sdhci-pci 0000:09:00.1: restoring config space at offset 0x1 (was 0x100002, writing 0x100006)
[  372.786031] ------------[ cut here ]------------
[  372.786044] WARNING: at /home/apw/COD/linux/drivers/pci/pci-driver.c:607 pci_has_legacy_pm_support+0x32/0x60()
[  372.786050] Hardware name: Latitude XT3
[  372.786053] Modules linked in: hidp rfcomm bnep snd_hda_codec_hdmi snd_hda_codec_idt binfmt_misc snd_hda_intel snd_hda_codec snd_hwdep snd_pcm snd_seq_midi snd_rawmidi snd_seq_midi_event snd_seq snd_timer snd_seq_device snd soundcore snd_page_alloc cdc_acm cdc_wdm cdc_ncm usbnet joydev btusb i915 drm_kms_helper drm i2c_algo_bit dell_laptop lp dcdbas ppdev mei(C) bluetooth hid_ntrig psmouse dell_wmi serio_raw sparse_keymap video uvcvideo videodev parport_pc wmi parport usbhid hid ahci firewire_ohci libahci sdhci_pci sdhci firewire_core crc_itu_t e1000e
[  372.786132] Pid: 2585, comm: kworker/u:2 Tainted: G        WC   3.2.0-030200rc2-generic #201111151435
[  372.786138] Call Trace:
[  372.786151]  [<c10478d2>] warn_slowpath_common+0x72/0xa0
[  372.786160]  [<c12c3272>] ? pci_has_legacy_pm_support+0x32/0x60
[  372.786169]  [<c12c3272>] ? pci_has_legacy_pm_support+0x32/0x60
[  372.786180]  [<c1047922>] warn_slowpath_null+0x22/0x30
[  372.786189]  [<c12c3272>] pci_has_legacy_pm_support+0x32/0x60
[  372.786197]  [<c12c38b7>] pci_pm_resume+0x37/0xa0
[  372.786206]  [<c12c3880>] ? pci_pm_thaw+0x80/0x80
[  372.786215]  [<c136c1be>] pm_op+0xfe/0x1e0
[  372.786224]  [<c136e325>] ? pm_runtime_enable+0x45/0x70
[  372.786232]  [<c136cca3>] device_resume+0xb3/0x140
[  372.786239]  [<c136cd4e>] async_resume+0x1e/0x50
[  372.786249]  [<c106ddbb>] async_run_entry_fn+0x6b/0x170
[  372.786259]  [<c106017e>] process_one_work+0x10e/0x3b0
[  372.786265]  [<c1062232>] ? maybe_create_worker+0xd2/0xe0
[  372.786273]  [<c106dd50>] ? async_schedule+0x20/0x20
[  372.786280]  [<c1062490>] worker_thread+0x140/0x3b0
[  372.786287]  [<c1062350>] ? manage_workers+0x110/0x110
[  372.786295]  [<c1066674>] kthread+0x74/0x80
[  372.786302]  [<c1066600>] ? kthread_worker_fn+0x160/0x160
[  372.786311]  [<c154c57e>] kernel_thread_helper+0x6/0x10
[  372.786316] ---[ end trace b4512c47257ab9e5 ]---
[  372.786333] sdhci-pci 0000:09:00.1: PCI INT B -> GSI 18 (level, low) -> IRQ 18
[  372.786347] sdhci-pci 0000:09:00.1: setting latency timer to 64
[  372.794765] i915 0000:00:02.0: setting latency timer to 64
[  372.912813] watchdog: only one watchdog can use /dev/watchdog.
[  372.912819] watchdog: error registering /dev/watchdog (err=-16).
[  372.912823] mei: unable to register watchdog device.
[  372.917948] snd_hda_intel 0000:00:1b.0: PCI INT A -> GSI 22 (level, low) -> IRQ 22
[  372.917958] ahci 0000:00:1f.2: setting latency timer to 64
[  372.917965] snd_hda_intel 0000:00:1b.0: setting latency timer to 64
[  372.918191] snd_hda_intel 0000:00:1b.0: irq 42 for MSI/MSI-X
[  372.933956] sd 0:0:0:0: [sda] Starting disk
[  372.989761] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
[  373.005783] firewire_core: skipped bus generations, destroying all nodes
[  373.057861] e1000e 0000:00:19.0: wake-up capability disabled by ACPI
[  373.057877] e1000e 0000:00:19.0: PME# disabled
[  373.058022] e1000e 0000:00:19.0: irq 44 for MSI/MSI-X
[  373.134458] Extended CMOS year: 2000
[  373.253543] ata2: SATA link down (SStatus 0 SControl 300)
[  373.261548] ata1: SATA link up 3.0 Gbps (SStatus 123 SControl 300)
[  373.505353] firewire_core: rediscovered device fw0
[  373.649567] ata6: SATA link down (SStatus 0 SControl 300)
[  373.649663] ata4: SATA link down (SStatus 0 SControl 300)
[  373.649820] ata5: SATA link down (SStatus 0 SControl 300)
[  373.649908] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by device (Stat=0x51 Err=0x04)
[  373.698382] psmouse serio1: hgpk: ID: 73 02 64
[  376.347633] e1000e: eth0 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: Rx/Tx
[  376.567476] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by device (Stat=0x51 Err=0x04)
[  376.567941] ata1.00: configured for UDMA/133
[  377.847885] PM: resume of devices complete after 5087.190 msecs
[  377.847951] PM: resume devices took 5.088 seconds
[  377.848050] PM: Finishing wakeup.
[  377.848050] Restarting tasks ... done.
[  377.851337] video LNXVIDEO:00: Restoring backlight state
[  377.883270] [drm:drm_mode_getfb] *ERROR* invalid framebuffer id

And that's it.
-- 
Stefan Richter
-=====-==-== ==-- ---=-
http://arcgraph.de/sr/



