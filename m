From: Jim Radford <radford@indigita.com>
Subject: [OOPS] sbp2/hotplug 2.6.0-test9
Message-ID: <20031117220839.GA6501@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 17 13:12:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I got this with the latest linux1384 svn on 2.6.0-test9.

Unable to handle kernel NULL pointer dereference at virtual address 00000000
 printing eip:
c023ea6f
*pde = 00000000
Oops: 0000 [#1]
CPU:    0
EIP:    0060:[<c023ea6f>]    Not tainted
EFLAGS: 00010246
EIP is at get_kobj_path_length+0x19/0x30
eax: 00000000   ebx: 00000000   ecx: ffffffff   edx: c815ca38
esi: 00000001   edi: 00000000   ebp: ccaa7e08   esp: ccaa7dfc
ds: 007b   es: 007b   ss: 0068
Process knodemgrd_0 (pid: 918, threadinfo=ccaa6000 task=cc98d900)
Stack: c02c3cd1 c815cc19 c0553d60 ccaa7e50 c023ec04 c0553d60 c815ca38 000001c8
       c0183acb ccaa7e28 d2748880 c815cc00 c8dd4c00 00000000 c0510c80 c04ba290
       00000000 ccaa7e58 c815ca38 c815ca30 c055dba0 ccaa7e68 c023f0b1 c04b1d06
Call Trace:
 [<c02c3cd1>] class_hotplug_filter+0x0/0x30
 [<c023ec04>] kset_hotplug+0x133/0x264
 [<c0183acb>] sysfs_get_dentry+0x67/0x6e
 [<c023f0b1>] kobject_del+0x68/0x6a
 [<c02c3f6c>] class_device_del+0xa0/0xcc
 [<c02c3fac>] class_device_unregister+0x14/0x22
 [<c031b8e8>] scsi_remove_device+0x28/0xb2
 [<d4930cb4>] sbp2_remove_device+0x84/0x228 [sbp2]
 [<d4930561>] sbp2_remove+0x41/0x5b [sbp2]
 [<c02c33ab>] device_release_driver+0x62/0x64
 [<c02c34cf>] bus_remove_device+0x54/0x93
 [<c02c23b4>] device_del+0x5f/0x98
 [<c02c2401>] device_unregister+0x14/0x22
 [<d4922bf3>] nodemgr_remove_node_uds+0x22/0x31 [ieee1394]
 [<d4922c1a>] nodemgr_remove_ne+0x18/0x71 [ieee1394]
 [<d49243e9>] nodemgr_node_probe+0xc4/0x104 [ieee1394]
 [<d492475f>] nodemgr_host_thread+0x168/0x197 [ieee1394]
 [<d49245f7>] nodemgr_host_thread+0x0/0x197 [ieee1394]
 [<c0108eb9>] kernel_thread_helper+0x5/0xb

Code: f2 ae f7 d1 49 8b 52 24 8d 74 31 01 85 d2 75 e7 5b 89 f0 5e



