Message-ID: <495DF776.4020003@s5r6.in-berlin.de>
Date: Fri, 02 Jan 2009 12:16:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
	<1230884541.21144.376.camel@localhost.localdomain>
In-Reply-To: <1230884541.21144.376.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Thu, 2009-01-01 at 14:13 +0100, Stefan Richter wrote:
>> Do we need variants of the ioctls for iso resource management which
>> support libraw1394's raw1394_channel_modify() and
>> raw1394_bandwidth_modify()?  These ioctls would perform the necessary
>> communication to allocate or deallocate resources but they would not
>> enable automatic re- and deallocation.
>> 
>> The only benefit of such variants would be that a client which uses
>> these two libraw1394 calls would not require write permissions to the
>> IRM's /def/fw* file.
>> 
> 
> Yes, I think we should have such capability.  For example, we might want
> to allocate or deallocate resources "on behalf" of another device and
> automatic re-allocation for the lifetime of our application might not
> make sense in that case.
> 
> Doesn't FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE do exactly what you are
> suggesting?

Yes, that's what it does --- or will do, since it's not actually
implemented yet...

Jay's version of the patch had something different --- only one
allocation ioctl which had mode flags; there was only one flag so far to
toggle auto-reallocation, while auto-deallocation was always on:
http://user.in-berlin.de/~s5r6/linux1394/pending/firewire-add-support-for-iso-resource-management__v4.patch

> Also, I presume that FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE should _not_
> cause the resource to be automatically freed upon closing of the fd.  Is
> that currently the semantics of it?

Yes, the allocation will stay at the IRM for the lifetime of a bus
generation, independently of the lifetime of the fd.

I.e. the diff which I posted includes what it takes to support
libraw1394-style iso resource management by ioctls on any available
device file.  If we were to drop this capability ( = let userspace do
this via lock transactions to the IRM), then the <linux/firewire-cdev.h>
diff would lose two of the four ioctls and 40% of the new documentation
comments.

But...

>> However, this would *not* solve the current issue that dvgrab and kino
>> require write permission to the local nodes or the IRM's /dev/fw*.  (I
>> haven't figured out yet which one it is, since they are typically the
>> same, and for what purpose dvgrab and kino need it.  Do they maintain a
>> input plug register on the local node?  AFAICT neither dvgrab nor kino
>> use raw1394_channel_modify and raw1394_bandwidth_modify, not even
>> through libiec61883.)
> 
> libraw1394 requires write access to the local node in order to do
> enumeration.  See line 164 of fw.c.  It looks for any node in which
> node_id == local_node_id to count the total number of ports.  If local
> nodes are not writable, it cannot do this test, and comes up with a
> total of 0 ports, causing most applications to fail.

Ah!  Thanks for the pointer.

Also, fw_set_port() has some similar code to set handle->local_fd, and
then there is lots of code which uses local_fd although some of it could
work with any other fd of any node on the respective bus:
  - fw_reset_bus_new(),
  - fw_arm_register(), fw_arm_unregister(),
  - fw_start_fcp_listen(), fw_stop_fcp_listen(),
  - fw_read_cycle_timer().
All these functions can be changed to use a default_fd instead local_fd;
only fw_get_config_rom() still needs the local_fd.

> That's a pretty severe limitation and it would be nice if it could be
> solved.

Yes, definitely.  We really should get libraw1394 users like kino and
dvgrab (though not necessarily users like gscanbus, firecontrol) running
on top of juju without write access to the local node's fd.  Well, I
personally don't care much because the security concerns regarding
access to the local node's file are IMO off of the real security issues
--- but that's just my opinion which doesn't count at all in the end.

When we solve this, then we also want raw1394_channel_modify() and
raw1394_bandwidth_modify() to work without access to the IRM node's
device file.  I.e. this tells me that the two "_ONCE" ioctls need to go in.

> Is there a better way to get node_id and local_node_id of each
> device, perhaps using sysfs?

Currently sysfs doesn't indicate local nodes.

So we would need an extension of our sysfs interface or of the ioctl
interface or somehow work with the existing ioctls.

Actually, we should be able to solve libraw1394's issue with the current
ioctls:  fw.c::scan_devices() can look at fw_cdev_get_info.card of all
device files which it is able to open.  We know that each "port" has a
unique card index.  Every time scan_devices() encounters a new card
index, it knows that it found another "port".

It's not super efficient but it should work without ABI extension.

I haven't looked at libdc1394's /dev scanning code yet.  Do you have
some requirements in this department which call for an ioctl addition?
I brought up the question of a new ioctl to determine the maximum device
speed; such a new ioctl could also be used to get some other readily
available information out of the kernel like number of cards, topology
maps, whatever...
-- 
Stefan Richter
-=====-==--= ---= ---=-
http://arcgraph.de/sr/



