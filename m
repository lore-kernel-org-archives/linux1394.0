From: Ben Collins <bcollins@debian.org>
Subject: Re: [OOPS] sbp2/hotplug 2.6.0-test9
Message-ID: <20031119010859.GD476@phunnypharm.org>
References: <20031117220839.GA6501@indigita.com>
Mime-Version: 1.0
In-Reply-To: <20031117220839.GA6501@indigita.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 18 17:11:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

> Call Trace:
>  [<c02c3cd1>] class_hotplug_filter+0x0/0x30
>  [<c023ec04>] kset_hotplug+0x133/0x264
>  [<c0183acb>] sysfs_get_dentry+0x67/0x6e
>  [<c023f0b1>] kobject_del+0x68/0x6a
>  [<c02c3f6c>] class_device_del+0xa0/0xcc
>  [<c02c3fac>] class_device_unregister+0x14/0x22
>  [<c031b8e8>] scsi_remove_device+0x28/0xb2
>  [<d4930cb4>] sbp2_remove_device+0x84/0x228 [sbp2]
>  [<d4930561>] sbp2_remove+0x41/0x5b [sbp2]
>  [<c02c33ab>] device_release_driver+0x62/0x64
>  [<c02c34cf>] bus_remove_device+0x54/0x93
>  [<c02c23b4>] device_del+0x5f/0x98
>  [<c02c2401>] device_unregister+0x14/0x22
>  [<d4922bf3>] nodemgr_remove_node_uds+0x22/0x31 [ieee1394]
>  [<d4922c1a>] nodemgr_remove_ne+0x18/0x71 [ieee1394]
>  [<d49243e9>] nodemgr_node_probe+0xc4/0x104 [ieee1394]
>  [<d492475f>] nodemgr_host_thread+0x168/0x197 [ieee1394]
>  [<d49245f7>] nodemgr_host_thread+0x0/0x197 [ieee1394]
>  [<c0108eb9>] kernel_thread_helper+0x5/0xb

Ah, this is a problem I am still working on. Crazy changes forcing me to
rewrite half the nodemgr layer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



