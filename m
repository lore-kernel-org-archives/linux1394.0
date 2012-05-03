Date: Thu, 03 May 2012 03:47:25 +0000
From: Ayan George <ayan.george@canonical.com>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <4fa1ffcd.zjOmnJ/ux7HuTqoX%ayan.george@canonical.com>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <4F93E3CF.4050409@ladisch.de>
	<4F978FF1.1060609@canonical.com> <20120430105412.59db86aa@stein>
	<4F9E9AF2.9080703@ladisch.de>
In-Reply-To: <4F9E9AF2.9080703@ladisch.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: stefanr@s5r6.in-berlin.de, clemens@ladisch.de
Cc: ming.lei@canonical.com, linux1394-devel@lists.sf.net, anael@free-h.org

Clemens Ladisch <clemens@ladisch.de> wrote:
>
> Ayan, please try the patch below.
>
[snip!]
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2313,6 +2313,8 @@ static int ohci_enable(struct fw_card *card,
>  	reg_write(ohci, OHCI1394_LinkControlSet,
>  		  OHCI1394_LinkControl_cycleTimerEnable |
>  		  OHCI1394_LinkControl_cycleMaster);
> +	flush_writes(ohci);
> +	msleep(12345);
>
>  	reg_write(ohci, OHCI1394_ATRetries,
>  		  OHCI1394_MAX_AT_REQ_RETRIES |

Here are the kernel logs after applying that patch:

May  3 23:20:08 oem-Precision-M4700 kernel: [  723.611949] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, low) -> IRQ 19
May  2 23:20:08 oem-Precision-M4700 kernel: [  723.613890] firewire_ohci 0000:0c:00.0: setting latency timer to 64
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.114648] firewire_ohci 0000:0c:00.0: SClk is off, cannot write register 0x0f0
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.116577] Pid: 5508, comm: modprobe Tainted: P         C O 3.2.0-24-generic #38~o2micro1
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.118487] Call Trace:
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.120408] [<ffffffffa00dc332>] reg_rw_sclk+0xe2/0x1a0 [firewire_ohci]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.122350] [<ffffffffa00dc411>] reg_write_sclk_wait+0x21/0x30 [firewire_ohci]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.124294] [<ffffffffa00e14ee>] ohci_enable+0x14e/0x670 [firewire_ohci]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.126227] [<ffffffffa084c54f>] ? fw_compute_block_crc+0x3f/0x60 [firewire_core]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.128174] [<ffffffffa084c979>] fw_card_add+0x49/0x90 [firewire_core]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.130112] [<ffffffffa00e22e6>] pci_probe+0x45a/0x597 [firewire_ohci]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.132061] [<ffffffff8103dcf9>] ? default_spin_lock_flags+0x9/0x10
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.134003] [<ffffffff813345ac>] local_pci_probe+0x5c/0xd0
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.135946] [<ffffffff81335e59>] __pci_device_probe+0xf9/0x100
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.137890] [<ffffffff8130ce5a>] ? kobject_get+0x1a/0x30
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.139831] [<ffffffff81335e9a>] pci_device_probe+0x3a/0x60
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.141776] [<ffffffff813f50e8>] really_probe+0x68/0x190
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.143722] [<ffffffff813f5375>] driver_probe_device+0x45/0x70
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.145672] [<ffffffff813f544b>] __driver_attach+0xab/0xb0
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.147616] [<ffffffff813f53a0>] ? driver_probe_device+0x70/0x70
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.149562] [<ffffffff813f53a0>] ? driver_probe_device+0x70/0x70
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.151515] [<ffffffff813f41dc>] bus_for_each_dev+0x5c/0x90
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.153466] [<ffffffff813f4eae>] driver_attach+0x1e/0x20
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.155422] [<ffffffff813f4b00>] bus_add_driver+0x1a0/0x270
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.157391] [<ffffffffa0590000>] ? 0xffffffffa058ffff
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.159347] [<ffffffff813f59b6>] driver_register+0x76/0x140
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.161309] [<ffffffffa0590000>] ? 0xffffffffa058ffff
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.163265] [<ffffffff81335b36>] __pci_register_driver+0x56/0xd0
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.165231] [<ffffffff81042923>] ? set_memory_nx+0x43/0x50
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.167203] [<ffffffffa059001e>] fw_ohci_init+0x1e/0x1000 [firewire_ohci]
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.169176] [<ffffffff81002040>] do_one_initcall+0x40/0x180
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.171147] [<ffffffff810a891e>] sys_init_module+0xbe/0x230
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.173116] [<ffffffff81664d82>] system_call_fastpath+0x16/0x1b
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.175095] firewire_ohci 0000:0c:00.0: /home/ayan/git-repos/ubuntu-precise/drivers/firewire/ohci.c,ohci_enable(),2476: reg_write_sclk_wait() failed.
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.177193] firewire_ohci 0000:0c:00.0: PCI INT A disabled
May  2 23:20:21 oem-Precision-M4700 kernel: [  737.179241] firewire_ohci: probe of 0000:0c:00.0 failed with error -11


