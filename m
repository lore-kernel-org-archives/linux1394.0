From: kernel-stuff@comcast.net
Subject: sleeping function called from invalid context
Message-Id: <112920040045.13982.41AA71160002E3080000369E220074818400009A9B9CD3040A029D0A05@comcast.net>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="NextPart_Webmail_9m3u9jl4l_13982_1101689110_0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 28 16:46:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

--NextPart_Webmail_9m3u9jl4l_13982_1101689110_0
Content-Type: text/plain
Content-Transfer-Encoding: 8bit

Hi
I have a Sony DCR TRV240 camcorder which I am trying to use with Linux. I use Kino for capturing the video. I get the below error messages in syslog while
the capture is going on.

Below are the other details and DMESG output - Let me know if more info is needed.

Thanks!
Parry.

Kernel version - Linux localhost.localdomain 2.6.9-1.681_FC3 #1 Thu Nov 18 15:10:10 EST 2004 i686 athlon i386 GNU/Linux
libraw1394-0.10.1-3
OHCI Driver
LSPCI output attached
Kino 0.7.5-1.1.

Relevant DMESG messages
----------------------------
ieee1394: raw1394: /dev/raw1394 device initialized
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0800460102e81a7c]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Debug: sleeping function called from invalid context at mm/slab.c:2063
in_atomic():0[expected: 0], irqs_disabled():1
 [<0211cbcb>] __might_sleep+0x7d/0x8a
 [<0214bf9f>] __kmalloc+0x42/0x7d
 [<32b9abf2>] alloc_dma_rcv_ctx+0x5f/0x3a3 [ohci1394]
 [<32b980ad>] ohci_devctl+0x1dc/0x799 [ohci1394]
 [<0215222e>] follow_page_pte+0xec/0xfd
 [<32bec615>] hpsb_listen_channel+0x3f/0x46 [ieee1394]
 [<32ddd2ac>] handle_iso_listen+0x11c/0x268 [raw1394]
 [<32de0c47>] state_connected+0xf1/0x1c7 [raw1394]
 [<32de0d9b>] raw1394_write+0x7e/0x92 [raw1394]
 [<02165c82>] vfs_write+0xb6/0xe2
 [<02165d4c>] sys_write+0x3c/0x62
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
Debug: sleeping function called from invalid context at include/asm/semaphore.h:107
in_atomic():0[expected: 0], irqs_disabled():1
 [<0211cbcb>] __might_sleep+0x7d/0x8a
 [<02245afd>] dma_pool_destroy+0x1a/0x114
 [<32b9ab6a>] free_dma_rcv_ctx+0x9f/0xc8 [ohci1394]
 [<32b98649>] ohci_devctl+0x778/0x799 [ohci1394]
 [<32bec657>] hpsb_unlisten_channel+0x3b/0x3e [ieee1394]
 [<32ddd33b>] handle_iso_listen+0x1ab/0x268 [raw1394]
 [<32de0c47>] state_connected+0xf1/0x1c7 [raw1394]
 [<32de0d9b>] raw1394_write+0x7e/0x92 [raw1394]
 [<02165c82>] vfs_write+0xb6/0xe2
 [<02165d4c>] sys_write+0x3c/0x62
application kino uses obsolete OSS audio interface
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
ohci1394: fw-host0: Waking dma ctx=0 ... processing is probably too slow
Debug: sleeping function called from invalid context at include/asm/semaphore.h:107
in_atomic():0[expected: 0], irqs_disabled():1
 [<0211cbcb>] __might_sleep+0x7d/0x8a
 [<02245afd>] dma_pool_destroy+0x1a/0x114
 [<32b9ab6a>] free_dma_rcv_ctx+0x9f/0xc8 [ohci1394]
 [<32b98649>] ohci_devctl+0x778/0x799 [ohci1394]
 [<32bec657>] hpsb_unlisten_channel+0x3b/0x3e [ieee1394]
 [<32ddd33b>] handle_iso_listen+0x1ab/0x268 [raw1394]
 [<32de0c47>] state_connected+0xf1/0x1c7 [raw1394]
 [<32de0d9b>] raw1394_write+0x7e/0x92 [raw1394]
 [<02165c82>] vfs_write+0xb6/0xe2
 [<02165d4c>] sys_write+0x3c/0x62
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0800460102e81a7c]

--NextPart_Webmail_9m3u9jl4l_13982_1101689110_0
Content-Type: application/octet-stream; name="lspci.out"
Content-Transfer-Encoding: 7bit

00:00.0 Host bridge: nVidia Corporation nForce3 Host Bridge (rev a4)
00:01.0 ISA bridge: nVidia Corporation nForce3 LPC Bridge (rev a6)
00:01.1 SMBus: nVidia Corporation nForce3 SMBus (rev a4)
00:02.0 USB Controller: nVidia Corporation nForce3 USB 1.1 (rev a5)
00:02.1 USB Controller: nVidia Corporation nForce3 USB 1.1 (rev a5)
00:02.2 USB Controller: nVidia Corporation nForce3 USB 2.0 (rev a2)
00:06.0 Multimedia audio controller: nVidia Corporation nForce3 Audio (rev a2)
00:06.1 Modem: nVidia Corporation: Unknown device 00d9 (rev a2)
00:08.0 IDE interface: nVidia Corporation nForce3 IDE (rev a5)
00:0a.0 PCI bridge: nVidia Corporation nForce3 PCI Bridge (rev a2)
00:0b.0 PCI bridge: nVidia Corporation nForce3 AGP Bridge (rev a4)
00:18.0 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] HyperTransport Technology Configuration
00:18.1 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] Address Map
00:18.2 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] DRAM Controller
00:18.3 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] Miscellaneous Control
01:00.0 VGA compatible controller: nVidia Corporation NV17 [GeForce4 440 Go 64M] (rev a3)
02:00.0 FireWire (IEEE 1394): Texas Instruments TSB43AB21 IEEE-1394a-2000 Controller (PHY/Link)
02:01.0 Ethernet controller: Realtek Semiconductor Co., Ltd. RTL-8139/8139C/8139C+ (rev 10)
02:02.0 Network controller: Broadcom Corporation BCM4306 802.11b/g Wireless LAN Controller (rev 03)
02:04.0 CardBus bridge: Texas Instruments PCI1620 PC Card Controller (rev 01)
02:04.1 CardBus bridge: Texas Instruments PCI1620 PC Card Controller (rev 01)
02:04.2 System peripheral: Texas Instruments PCI1620 Firmware Loading Function (rev 01)

--NextPart_Webmail_9m3u9jl4l_13982_1101689110_0--



