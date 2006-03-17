Message-ID: <441B1388.20704@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: hotplug support for SCSI disks
References: <1142598225.25906.256865850@webmail.messagingengine.com>
In-Reply-To: <1142598225.25906.256865850@webmail.messagingengine.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 17 11:57:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Leon Woestenberg <leonw@mailcan.com>
Cc: linux1394-devel@lists.sourceforge.net

Leon Woestenberg wrote:
> we are working on 2.6.15 hotplug support for SCSI disks (but outside
> IEEE1394 context) for a Marvell SATA controller (which is implemented as
> a SCSI host device driver under Linux). However, as none of the standard
> SCSI host drivers seem to support calls to scsi_add_device() and
> scsi_remove_device() I am asking for advice on the IEEE1394 list, as you
> guys happen to be hotplugging all over the place.

There are other drivers which call scsi_{add,remove}_device. But now 
that you are asking, it looks rather strange to me how they do it. (I 
will post at linux-scsi and Cc you.)

linux1394-devel is at once a good and a bad place to discuss such 
topics. SCSI device hot removal did not work in sbp2 in several 2.6.x 
releases before 2.6.13.4. This means we sometimes didn't always use the 
SCSI API correctly either (the API changes over time, though not 
radically) but at least learned of one or other pitfall by the way.

> What we see happen, is that our first device unplug (of /dev/sda) is
> handled correctly. Then, a replug of the same drive is handled OK as
> well, BUT the device gets a new device name in /dev/, for example
> /dev/sde instead of /dev/sda. Subsequent unplugs and replugs of that
> drive are no longer handled correctly.

The expected behaviour would be for example:
1. Add a disk. This will be associated with /dev/sda.
2. Add another disk. Will be associated with /dev/sdb.
3. Remove the first disk. /dev/sda will become unused.
4. Add a disk. It will be associated with /dev/sda.
The disk in step 4 may be the same disk as or a different disk from the 
disk in step 1.

What sbp2 does under 2.6.14+ is pretty straightforward: For each logical 
unit, we call
	scsi_host_alloc
	scsi_add_host
	scsi_add_device
	...
	scsi_remove_device
	scsi_remove_host
	scsi_host_put
and it works indeed. Under Linux 2.6.13.x, there was also a call to 
scsi_device_put required since scsi_add_device handed the device over 
with one reference held. This has been changed in the SCSI core in 2.6.14.

Furthermore, when a logical unit is to be removed, sbp2 takes care that 
the upper levels of the SCSI stack are able to send commands to this 
device and that these commands are completed in one way or another. By 
the time when scsi_remove_device returns, any SCSI high-level drivers 
like sd will have their shutdown method and their remove method completed.

The remove method of sd will release the associated sd device. In 
particular, sd will free sd's own resources and drop references on the 
block device and on the underlying generic device.

BTW, having an exclusive Scsi_Host for each logical unit is somewhat of 
a waste but currently the easiest way to go for sbp2, for a few reasons.

So, even though sbp2 is not the only driver which is using 
scsi_{add,remove}_device, it is unique among this class of drivers as it 
also attaches no more than one logical unit to each Scsi_Host.

Furthermore, sbp2 does not use the Linux SCSI core's scsi_target, nor 
does it use "transport attributes". From what I have gathered from 
linux-scsi, both have been prone to messed-up reference counts and 
similar bugs in the mid and low levels of the SCSI stack.

> We are using the udev userspace daemon.

I am personally running a setup with static device files and cannot 
comment on udev. While I am not sure if udev may be involved in having a 
reference on a device sticking around, I rather think that the cause for 
the device enumeration problem you are facing sits in the kernel.

> Does anyone have a clue where we should be seeking in the kernel sources
> for this behaviour?

You should inspect your code (and layers with which it interacts) where 
references on one or another kind of device structure may be held.

Take care that everything which was allocated will also be freed, and 
everything of which a reference was taken will also have the reference 
dropped (by get and put functions). There was for example a minor 
deallocation bug in a certain failure path of sbp2 in Linux 2.6.15 which 
subsequently lead to strange problems.
-- 
Stefan Richter
-=====-=-==- --== =---=
http://arcgraph.de/sr/



