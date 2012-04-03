Message-ID: <4F7ACD74.8000206@free-h.org>
Date: Tue, 03 Apr 2012 12:14:12 +0200
From: Anael <anael@free-h.org>
MIME-Version: 1.0
Subject: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Content-Type: multipart/mixed; boundary="------------000108000805050009010609"
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

This is a multi-part message in MIME format.
--------------000108000805050009010609
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

I use Ubuntu 10.10 on a laptop dell latitude e5520.
When I take to hibernate the computer, and then I reboot it, appears an 
error :
> firewire_ohci : Register access failure - please notify 
> linux1394-devel@lists.sf.net


uname -a  :
> Linux Anael-Ubuntu-IUT 3.0.0-17-generic-pae #30-Ubuntu SMP Thu Mar 8 
> 17:53:35 UTC 2012 i686 i686 i386 GNU/Linux

I attach to the email a cat of the syslog on the reboot time of the 
machine (going out of hibernation).

What could I do in order to help you to debug this problem ?

Regards,
Anael

--------------000108000805050009010609
Content-Type: text/x-log;
 name="ahci.log"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="ahci.log"

Apr  2 13:06:12 Anael-Ubuntu-IUT kernel: [52318.244478] PM: Syncing filesystems ... done.
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52318.700453] Freezing user space processes ... (elapsed 0.01 seconds) done.
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52318.716691] Freezing remaining freezable tasks ... (elapsed 0.01 seconds) done.
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52318.733016] PM: Preallocating image memory... done (allocated 557350 pages)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.506716] PM: Allocated 2229400 kbytes in 0.77 seconds (2895.32 MB/s)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.506719] Suspending console(s) (use no_console_suspend to debug)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.507242] ACPI handle has no context!
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.507256] sdhci-pci 0000:09:00.1: PCI INT B disabled
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.507269] ACPI handle has no context!
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.715239] HDA Intel 0000:00:1b.0: PCI INT A disabled
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.731125] PM: freeze of drv:HDA Intel dev:0000:00:1b.0 complete after 223.905 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.910857] sd 0:0:0:0: [sda] Synchronizing SCSI cache
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.911028] PM: freeze of drv:sd dev:0:0:0:0 complete after 404.731 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.911129] PM: freeze of drv:scsi dev:target0:0:0 complete after 404.837 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.911145] PM: freeze of drv:scsi dev:host0 complete after 404.775 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.927046] PM: freeze of drv:ahci dev:0000:00:1f.2 complete after 420.170 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.927085] PM: freeze of drv: dev:pci0000:00 complete after 420.080 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.927145] PM: freeze of devices complete after 421.043 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.927792] PM: late freeze of devices complete after 0.630 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.928057] ACPI: Preparing to enter system sleep state S4
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.947030] PM: Saving platform NVS memory
Apr  2 13:06:11 Anael-Ubuntu-IUT acpid: client 1127[0:0] has disconnected
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52319.950344] Disabling non-boot CPUs ...
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.054651] CPU 1 is now offline
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.158503] CPU 2 is now offline
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.262333] CPU 3 is now offline
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.262639] Extended CMOS year: 2000
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.262721] PM: Creating hibernation image:
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.344280] PM: Need to copy 403120 pages
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.344285] PM: Normal pages needed: 62494 + 1024, available pages: 165147
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.262746] PM: Restoring platform NVS memory
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.263472] Extended CMOS year: 2000
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.263502] Enabling non-boot CPUs ...
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.263604] Booting Node 0 Processor 1 APIC 0x2
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.263606] smpboot cpu 1: start_ip = 96000
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.273876] Initializing CPU#1
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.371644] CPU1 is up
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.372016] Booting Node 0 Processor 2 APIC 0x1
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.372019] smpboot cpu 2: start_ip = 96000
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.374962] Switched to NOHz mode on CPU #1
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.382306] Initializing CPU#2
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.483460] CPU2 is up
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.483843] Booting Node 0 Processor 3 APIC 0x3
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.483845] smpboot cpu 3: start_ip = 96000
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.486795] Switched to NOHz mode on CPU #2
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.494115] Initializing CPU#3
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.595533] CPU3 is up
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.598633] Switched to NOHz mode on CPU #3
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.599090] ACPI: Waking up from system sleep state S4
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.850496] mei 0000:00:16.0: restoring config space at offset 0x1 (was 0x100006, writing 0x180006)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.850579] HDA Intel 0000:00:1b.0: restoring config space at offset 0x1 (was 0x100006, writing 0x100002)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.850986] ahci 0000:00:1f.2: restoring config space at offset 0x1 (was 0x2b00403, writing 0x2b00407)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.866293] firewire_ohci 0000:09:00.0: BAR 0: set to [mem 0xe3b30000-0xe3b30fff] (PCI address [0xe3b30000-0xe3b30fff])
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.882269] sdhci-pci 0000:09:00.1: BAR 0: set to [mem 0xe3b20000-0xe3b201ff] (PCI address [0xe3b20000-0xe3b201ff])
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.882393] sdhci-pci 0000:09:00.1: restoring config space at offset 0x1 (was 0x100002, writing 0x100006)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.882972] PM: early restore of devices complete after 32.614 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.892689] power_supply BAT0: parent PNP0C0A:00 should not be sleeping
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.976751] i915 0000:00:02.0: setting latency timer to 64
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.976763] ehci_hcd 0000:00:1a.0: setting latency timer to 64
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.976788] usb usb1: root hub lost power or was reset
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.976803] ehci_hcd 0000:00:1d.0: setting latency timer to 64
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.976819] usb usb2: root hub lost power or was reset
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.977055] iwlagn 0000:02:00.0: RF_KILL bit toggled to disable radio.
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.977101] sdhci-pci 0000:09:00.1: PCI INT B -> GSI 18 (level, low) -> IRQ 18
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.977113] sdhci-pci 0000:09:00.1: setting latency timer to 64
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.980662] ehci_hcd 0000:00:1a.0: cache line size of 64 is not supported
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52320.980691] ehci_hcd 0000:00:1d.0: cache line size of 64 is not supported
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.056221] HDA Intel 0000:00:1b.0: PCI INT A -> GSI 22 (level, low) -> IRQ 22
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.056229] HDA Intel 0000:00:1b.0: setting latency timer to 64
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.056274] ahci 0000:00:1f.2: setting latency timer to 64
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.056282] HDA Intel 0000:00:1b.0: irq 43 for MSI/MSI-X
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.056417] sd 0:0:0:0: [sda] Starting disk
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.109983] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.110044] PM: restore of drv:firewire_ohci dev:0000:09:00.0 complete after 133.269 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.110133] firewire_core: skipped bus generations, destroying all nodes
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.181885] tg3 0000:0a:00.0: wake-up capability disabled by ACPI
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.182033] tg3 0000:0a:00.0: PME# disabled
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.182036] PM: restore of drv:tg3 dev:0000:0a:00.0 complete after 205.195 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.193374] PM: restore of drv:battery dev:PNP0C0A:00 complete after 135.543 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.213810] PM: restore of drv:hub dev:2-0:1.0 complete after 236.949 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.213819] PM: restore of drv: dev:ep_81 complete after 236.951 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.213824] PM: restore of drv: dev:ep_00 complete after 236.936 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.213835] PM: restore of drv:hub dev:1-0:1.0 complete after 237.035 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.213842] PM: restore of drv: dev:ep_00 complete after 237.026 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.213845] PM: restore of drv: dev:ep_81 complete after 237.034 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.258215] Extended CMOS year: 2000
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.325611] usb 2-1: reset high speed USB device number 2 using ehci_hcd
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.373577] ata2: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.381543] ata5: SATA link down (SStatus 0 SControl 300)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.389509] ata6: SATA link down (SStatus 0 SControl 300)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.393780] ata2.00: configured for UDMA/100
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.397517] ata4: SATA link down (SStatus 0 SControl 300)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.405539] ata1: SATA link up 3.0 Gbps (SStatus 123 SControl 300)
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.453976] ata1.00: configured for UDMA/100
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.515094] PM: restore of drv:sd dev:0:0:0:0 complete after 538.322 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.515108] PM: restore of drv:scsi_device dev:0:0:0:0 complete after 538.317 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.562079] PM: restore of drv: dev:ep_00 complete after 585.283 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.562083] PM: restore of drv:hub dev:2-1:1.0 complete after 585.320 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.562092] PM: restore of drv: dev:ep_81 complete after 585.317 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.569245] usb 1-1: reset high speed USB device number 2 using ehci_hcd
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.609217] firewire_core: rediscovered device fw0
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.664576] PM: restore of drv:i915 dev:0000:00:02.0 complete after 688.857 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.805713] PM: restore of drv: dev:ep_00 complete after 829.409 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.805720] PM: restore of drv:hub dev:1-1:1.0 complete after 829.455 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.805734] PM: restore of drv: dev:ep_81 complete after 829.450 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806016] PM: restore of drv: dev:ep_00 complete after 829.453 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806020] PM: restore of drv:usbhid dev:1-1.1.3:1.0 complete after 829.343 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806023] PM: restore of drv:hub dev:1-1.1:1.0 complete after 829.499 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806029] PM: restore of drv: dev:ep_00 complete after 829.321 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806035] PM: restore of drv: dev:ep_81 complete after 829.345 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806039] PM: restore of drv: dev:ep_81 complete after 829.499 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.806043] PM: restore of drv:generic-usb dev:0003:046D:C03E.0001 complete after 141.609 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.808270] PM: restore of drv:hub dev:1-1.2:1.0 complete after 831.675 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.808494] PM: restore of drv: dev:ep_00 complete after 831.862 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.808498] PM: restore of drv: dev:ep_81 complete after 831.886 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.809069] PM: restore of devices complete after 833.620 msecs
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.809218] PM: Image restored successfully.
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.809220] Restarting tasks ... 
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.810437] usb 1-1.1: USB disconnect, device number 3
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.810442] usb 1-1.1.3: USB disconnect, device number 5
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.811189] done.
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.811212] PM: Basic memory bitmaps freed
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.811219] video LNXVIDEO:00: Restoring backlight state
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52321.909094] usb 1-1.2: USB disconnect, device number 4
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52322.947223] [drm:drm_mode_getfb] *ERROR* invalid framebuffer id
Apr  2 13:06:13 Anael-Ubuntu-IUT kernel: [52322.947256] [drm:drm_mode_getfb] *ERROR* invalid framebuffer id
Apr  2 13:06:14 Anael-Ubuntu-IUT acpid: client connected from 1127[0:0]
Apr  2 13:06:14 Anael-Ubuntu-IUT acpid: 1 client rule loaded
Apr  2 13:06:16 Anael-Ubuntu-IUT dbus[928]: [system] Activating service name='org.freedesktop.PackageKit' (using servicehelper)
Apr  2 13:06:20 Anael-Ubuntu-IUT dbus[928]: [system] Successfully activated service 'org.freedesktop.PackageKit'
Apr  2 13:06:21 Anael-Ubuntu-IUT anacron[8728]: Anacron 2.3 started on 2012-04-02
Apr  2 13:06:21 Anael-Ubuntu-IUT anacron[8728]: Normal exit (0 jobs run)
Apr  2 13:06:25 Anael-Ubuntu-IUT anacron[8895]: Anacron 2.3 started on 2012-04-02
Apr  2 13:06:25 Anael-Ubuntu-IUT anacron[8895]: Normal exit (0 jobs run)
Apr  2 13:06:27 Anael-Ubuntu-IUT kernel: [52339.663499] EXT4-fs (sda5): re-mounted. Opts: errors=remount-ro,commit=0
Apr  2 13:06:27 Anael-Ubuntu-IUT NetworkManager[940]: <info> wake requested (sleeping: yes  enabled: yes)
Apr  2 13:06:27 Anael-Ubuntu-IUT NetworkManager[940]: <info> waking up and re-enabling...
Apr  2 13:06:27 Anael-Ubuntu-IUT NetworkManager[940]: <info> WWAN now enabled by management service
Apr  2 13:06:27 Anael-Ubuntu-IUT NetworkManager[940]: <info> (wlan0): now managed
Apr  2 13:06:27 Anael-Ubuntu-IUT NetworkManager[940]: <info> (wlan0): device state change: unmanaged -> unavailable (reason 'managed') [10 20 2]
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (wlan0): bringing up device.
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (wlan0): deactivating device (reason 'managed') [2]
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> Unmanaged Device found; state CONNECTED forced. (see http://bugs.launchpad.net/bugs/191889)
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> Unmanaged Device found; state CONNECTED forced. (see http://bugs.launchpad.net/bugs/191889)
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): now managed
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): device state change: unmanaged -> unavailable (reason 'managed') [10 20 2]
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): bringing up device.
Apr  2 13:06:28 Anael-Ubuntu-IUT kernel: [52340.014722] tg3 0000:0a:00.0: irq 44 for MSI/MSI-X
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): preparing device.
Apr  2 13:06:28 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): deactivating device (reason 'managed') [2]
Apr  2 13:06:28 Anael-Ubuntu-IUT kernel: [52340.105869] ADDRCONF(NETDEV_UP): eth0: link is not ready
Apr  2 13:06:28 Anael-Ubuntu-IUT kernel: [52340.888547] usb 2-1.4: new low speed USB device number 3 using ehci_hcd
Apr  2 13:06:29 Anael-Ubuntu-IUT kernel: [52340.987845] input: Logitech USB Optical Mouse as /devices/pci0000:00/0000:00:1d.0/usb2/2-1/2-1.4/2-1.4:1.0/input/input16
Apr  2 13:06:29 Anael-Ubuntu-IUT kernel: [52340.988065] generic-usb 0003:046D:C05A.0002: input,hidraw0: USB HID v1.11 Mouse [Logitech USB Optical Mouse] on usb-0000:00:1d.0-1.4/input0
Apr  2 13:06:29 Anael-Ubuntu-IUT mtp-probe: checking bus 2, device 3: "/sys/devices/pci0000:00/0000:00:1d.0/usb2/2-1/2-1.4"
Apr  2 13:06:29 Anael-Ubuntu-IUT mtp-probe: bus: 2, device: 3 was not an MTP device
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): carrier now ON (device state 20)
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): device state change: unavailable -> disconnected (reason 'carrier-changed') [20 30 40]
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Auto-activating connection 'Auto eth0'.
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) starting connection 'Auto eth0'
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): device state change: disconnected -> prepare (reason 'none') [30 40 0]
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 1 of 5 (Device Prepare) scheduled...
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 1 of 5 (Device Prepare) started...
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 2 of 5 (Device Configure) scheduled...
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 1 of 5 (Device Prepare) complete.
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 2 of 5 (Device Configure) starting...
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): device state change: prepare -> config (reason 'none') [40 50 0]
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 2 of 5 (Device Configure) successful.
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 3 of 5 (IP Configure Start) scheduled.
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 2 of 5 (Device Configure) complete.
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 3 of 5 (IP Configure Start) started...
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): device state change: config -> ip-config (reason 'none') [50 70 0]
Apr  2 13:06:29 Anael-Ubuntu-IUT kernel: [52341.652607] tg3 0000:0a:00.0: eth0: Link is up at 100 Mbps, full duplex
Apr  2 13:06:29 Anael-Ubuntu-IUT kernel: [52341.652611] tg3 0000:0a:00.0: eth0: Flow control is off for TX and off for RX
Apr  2 13:06:29 Anael-Ubuntu-IUT kernel: [52341.652743] ADDRCONF(NETDEV_CHANGE): eth0: link becomes ready
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Beginning DHCPv4 transaction (timeout in 45 seconds)
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> dhclient started with pid 8941
Apr  2 13:06:29 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 3 of 5 (IP Configure Start) complete.
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: Internet Systems Consortium DHCP Client 4.1.1-P1
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: Copyright 2004-2010 Internet Systems Consortium.
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: All rights reserved.
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: For info, please visit https://www.isc.org/software/dhcp/
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: 
Apr  2 13:06:30 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): DHCPv4 state changed nbi -> preinit
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: Listening on LPF/eth0/d0:67:e5:30:ad:09
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: Sending on   LPF/eth0/d0:67:e5:30:ad:09
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: Sending on   Socket/fallback
Apr  2 13:06:30 Anael-Ubuntu-IUT dhclient: DHCPDISCOVER on eth0 to 255.255.255.255 port 67 interval 3
Apr  2 13:06:31 Anael-Ubuntu-IUT avahi-daemon[939]: Joining mDNS multicast group on interface eth0.IPv6 with address fe80::d267:e5ff:fe30:ad09.
Apr  2 13:06:31 Anael-Ubuntu-IUT avahi-daemon[939]: New relevant interface eth0.IPv6 for mDNS.
Apr  2 13:06:31 Anael-Ubuntu-IUT avahi-daemon[939]: Registering new address record for fe80::d267:e5ff:fe30:ad09 on eth0.*.
Apr  2 13:06:33 Anael-Ubuntu-IUT dhclient: DHCPDISCOVER on eth0 to 255.255.255.255 port 67 interval 8
Apr  2 13:06:41 Anael-Ubuntu-IUT dhclient: DHCPDISCOVER on eth0 to 255.255.255.255 port 67 interval 14
Apr  2 13:06:42 Anael-Ubuntu-IUT dhclient: DHCPOFFER of 192.168.15.133 from 193.55.51.37
Apr  2 13:06:42 Anael-Ubuntu-IUT dhclient: DHCPREQUEST of 192.168.15.133 on eth0 to 255.255.255.255 port 67
Apr  2 13:06:42 Anael-Ubuntu-IUT dhclient: DHCPACK of 192.168.15.133 from 193.55.51.37
Apr  2 13:06:42 Anael-Ubuntu-IUT dhclient: bound to 192.168.15.133 -- renewal in 146 seconds.
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): DHCPv4 state changed preinit -> bound
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 4 of 5 (IP4 Configure Get) scheduled...
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 4 of 5 (IP4 Configure Get) started...
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info>   address 192.168.15.133
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info>   prefix 24 (255.255.255.0)
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info>   gateway 192.168.15.1
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info>   nameserver '193.55.51.37'
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info>   domain name 'ntiut2gre.iut2.upmf-grenoble.fr'
Apr  2 13:06:42 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 5 of 5 (IP Configure Commit) started...
Apr  2 13:06:42 Anael-Ubuntu-IUT avahi-daemon[939]: Joining mDNS multicast group on interface eth0.IPv4 with address 192.168.15.133.
Apr  2 13:06:42 Anael-Ubuntu-IUT avahi-daemon[939]: New relevant interface eth0.IPv4 for mDNS.
Apr  2 13:06:42 Anael-Ubuntu-IUT avahi-daemon[939]: Registering new address record for 192.168.15.133 on eth0.IPv4.
Apr  2 13:06:43 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): writing resolv.conf to /sbin/resolvconf
Apr  2 13:06:43 Anael-Ubuntu-IUT NetworkManager[940]: <info> (eth0): device state change: ip-config -> activated (reason 'none') [70 100 0]
Apr  2 13:06:43 Anael-Ubuntu-IUT NetworkManager[940]: <info> Policy set 'Auto eth0' (eth0) as default for IPv4 routing and DNS.
Apr  2 13:06:43 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) successful, device activated.
Apr  2 13:06:43 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 5 of 5 (IP Configure Commit) complete.
Apr  2 13:06:43 Anael-Ubuntu-IUT NetworkManager[940]: <info> Activation (eth0) Stage 4 of 5 (IP4 Configure Get) complete.
Apr  2 13:06:43 Anael-Ubuntu-IUT dbus[928]: [system] Activating service name='org.freedesktop.nm_dispatcher' (using servicehelper)
Apr  2 13:06:43 Anael-Ubuntu-IUT dbus[928]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Apr  2 13:06:54 Anael-Ubuntu-IUT ntpdate[9008]: no server suitable for synchronization found

--------------000108000805050009010609--

