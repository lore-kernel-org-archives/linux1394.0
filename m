From: Srihari Vijayaraghavan <harisri@bigpond.com>
Subject: [PROBLEM] ohci1394 oops under 2.6.3-rc2
MIME-Version: 1.0
Message-Id: <200402110612.15283.harisri@bigpond.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 01:13:04 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

eth1: 100Mbps Full-duplex operation.
ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e3006000-e30067ff]  
Max Packet=[4096]
Badness in kobject_get at lib/kobject.c:431

Call Trace:<ffffffff801b6cb6>{kobject_get+54} 
<ffffffff801f87f4>{get_device+20}
       <ffffffff801f9341>{bus_for_each_dev+113} 
<ffffffffa0095613>{:ieee1394:nodemgr_node_probe+131}
       <ffffffffa0091296>{:ieee1394:hpsb_write+134} 
<ffffffffa00959a2>{:ieee1394:nodemgr_host_thread+274}
       <ffffffff8011049b>{child_rip+8} 
<ffffffffa0095890>{:ieee1394:nodemgr_host_thread+0}
       <ffffffff80110493>{child_rip+0}
Unable to handle kernel paging request at 0000000000100100 RIP:
<ffffffff80151f16>{kfree+86}PML4 3e12d067 PGD 3f63a067 PMD 0
Oops: 0000 [1]
CPU 0
Pid: 676, comm: knodemgrd_0 Not tainted
RIP: 0010:[<ffffffff80151f16>] <ffffffff80151f16>{kfree+86}
RSP: 0018:000001003d945e18  EFLAGS: 00010002
RAX: 0000010001a03340 RBX: ffffffffa00a40f8 RCX: 0000000000000000
RDX: 000001003da580b0 RSI: 000001003d945ed8 RDI: 0000000000100100
RBP: ffffffffa00a40f0 R08: 0000000000000000 R09: 0000000000000000
R10: 00000000ffffffff R11: 0000000000000000 R12: 0000000000000000
R13: ffffffffa0093f00 R14: ffffffffa00a3fa0 R15: ffffffffa0095460
FS:  000000000051c540(0000) GS:ffffffff80370200(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
CR2: 0000000000100100 CR3: 0000000000101000 CR4: 00000000000006a0
Process knodemgrd_0 (pid: 676, stackpage=1003e1e7c50)
Stack: 0000000000000286 ffffffffa00a40f8 ffffffffa00950f0 ffffffff801b6d0a
       ffffffffa00a40c0 ffffffffa00a40b0 ffffffffa00a40c0 000001003e0a8668
       0000000000000000 ffffffff801f935a
Call Trace:<ffffffffa00950f0>{:ieee1394:nodemgr_hotplug+0} 
<ffffffff801b6d0a>{kobject_cleanup+74}
       <ffffffff801f935a>{bus_for_each_dev+138} 
<ffffffffa0095613>{:ieee1394:nodemgr_node_probe+131}
       <ffffffffa0091296>{:ieee1394:hpsb_write+134} 
<ffffffffa00959a2>{:ieee1394:nodemgr_host_thread+274}
       <ffffffff8011049b>{child_rip+8} 
<ffffffffa0095890>{:ieee1394:nodemgr_host_thread+0}
       <ffffffff80110493>{child_rip+0}

Code: 48 8b 1f 8b 03 3b 43 04 73 04 89 c0 eb 0c 48 89 de e8 14 fd
RIP <ffffffff80151f16>{kfree+86} RSP <000001003d945e18>
CR2: 0000000000100100
 <6>raw1394: /dev/raw1394 device initialized
SysRq : HELP : loglevel0-8 reBoot tErm kIll saK showMem powerOff showPc unRaw 
Sync showTasks Unmount
SysRq : Show Regs
SysRq : Show Regs
SysRq : Show State
SysRq : Show Memory
SysRq : Emergency Sync
SysRq : Resetting

Yes, the kernel does not respond to anything but Sysrq-R.

The hardware configuration:
Athlon 64 3200+
Gigabyte GA-K8VNXP, VIA K8T800
FireWire (IEEE 1394): Texas Instruments: Unknown device 8025 (rev 01)

Please feel free to ask for more information.

Thanks
Hari




