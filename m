Message-ID: <437F7D95.3070205@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire Disk behaviour / Genesys chips
References: <43785F19.1050804@users.sourceforge.net>
In-Reply-To: <43785F19.1050804@users.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 19 11:36:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: michael-lewis@users.sourceforge.net

Mike Lewis wrote on 2005-11-14:
[...]
> there seems to be some kind of "bounce" in the speed.
> It varies between 10.0 MB and about 3 or 4 MB second. A timout
> problem somewhere?

Check the kernel log for any messages from sbp2.

[...]
> I am seeing a permanent loop of:
> 
> udevd[9999]: get_netlink_msg: no ACTION in payload found,
>              skip event 'mount'
> udevd[9999]: get_netlink_msg: no ACTION in payload found,
>              skip event 'umount'
> 
> which go away when the FW disk is disconnected. Anyone got
> a better idea of the source of these messages?

You could add a printk (or HPSB_NOTICE) to 
drivers/ieee1394/ieee1394_core.c::hpsb_bus_reset() to check whether 
there are repeated bus resets. If there are bus resets during normal 
operation, i.e. long after a device was connected or disconnected, then 
the hardware is faulty.

> On booting up with the disk connected, sometimes the disk
> is not seen, even though ohci/sbp2 have been loaded.

Try reloading ohci1394 then or add the line
options ieee1394 disable_irm=1
to /etc/modpobe.d/anything_you_like (or if modprobe.d does not exist, to 
/etc/modprobe.conf) or update to Linux 2.6.14.X.
-- 
Stefan Richter
-=====-=-=-= =-== =--==
http://arcgraph.de/sr/



