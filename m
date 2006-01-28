Message-ID: <43DB6A3B.7070402@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>	 <1138399669.20521.19.camel@localhost>  <43DAA94C.5090604@s5r6.in-berlin.de> <1138404765.20521.30.camel@localhost>
In-Reply-To: <1138404765.20521.30.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 05:00:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Sat, 2006-01-28 at 00:14 +0100, Stefan Richter wrote:
>>Note another potential problem: Nodemgr does not represent nodes to the 
>>driver core which do not feature a ROM in General ROM format.
...
> It probably won't be able to actually talk to anything but other
> computers or smart devices :)

Well, it could be used to (attempt to) read/write at _any_ kind of 
device. Sure, debugging or forensics of computers and embedded devices 
will be the most relevant use cases. Both kinds of devices _usually_ 
feature a ROM... And you are lucky too: PCs with OHCI chip make the 
first region of the ROM available via physical DMA, i.e. even if the 
remote node's OS is halted, nodemgr will still get access to the bus 
info block etc.

Anyway, to rely on nodemgr in mem1394 has the following advantages and 
disadvantages AFAICS:

  + Mem1394 is able to use nodemgr's process context to add and remove
    devices. (This is not a big advantage. Mem1394 could start an own
    thread for this or, perhaps even simpler, use workqueue jobs to add
    and remove devices.)

  + Nodemgr/ mem1394 bind mem1394 devices to devices based on their GUID,
    therefore userspace programs can continue to access the same FireWire
    node through the same device file even after bus topology changed.

  - You artificially limit mem1394 to access only FireWire nodes which
    respond to config ROM reads.

  - You are extending nodemgr in a way that seems inelegant to me at
    the moment. You are duplicating functionality of unit directory
    handling to node entry handling, distorting the meaning of
    hpsb_protocol_driver along the way. I commented on this in the other
    post. I hope there is a more elegant way to accomplish what you want.

I admit the 2nd plus speaks strongly for going the nodemgr route.

>>BTW, I still don't comprehend why you need a driver core representation 
>>of FireWire nodes... :-) 
> 
> Well I need a sysfs representation of my /dev/fwmem-<node-id>.

Terminology nit picking: Nodemgr represents nodes based on their GUID 
a.k.a. EUI-64, which is an (unsurprisingly) globally unique and 
persistent property of FireWire nodes. The node ID (as well as the bus 
adapter via which the node can be reached) is a bus topology dependent 
(therefore volatile) property of nodes and treated by nodemgr as an 
ancilliary attribute of a node_entry.

> Wouldn't
> it be logical to have it associated with the actual sysfs representation
> of the node, which is through the device struct embedded in struct
> node_entry?

I'm starting to understand the value of this, at least for the inner 
workings of mem1394. So far I was assuming you are mostly wishing a 
userspace interface through sysfs besides the interface provided by the 
character devices.

> Here's some code illustrating the direction. It'll most likely not work
> properly. I really do need another device before I can continue
> developing this :)

Thanks.

...
> /* This function essentially clones hpsb_read. Might be better
>  * to create a new hpsb_read_user function instead... */
> static int mem1394_read(struct file *file, char __user * buffer,
> 			size_t count, loff_t *offset)

A hpsb_read_user() --- or actually any extension of the ieee1394 core's 
API --- is only warranted if there are at least two users of the API 
extension or if the desired funtionality can only be safely provided by 
the core. (For example, the latter is the case with dynamic minor device 
number dispatching.)

BTW, a mem1394_write() could of course be implemented too later, in case 
you aren't already interested in implementing it yourself.

> 	struct mem1394_file_info *fi = (struct mem1394_file_info*)file->private_data;
> 	/* lower levels only support count as a multiple of 4 */
> 	size_t submitcount = (count + (4-1)) & ~(4-1);

Quadlet alignment as well as differentiation between quadlet reads and 
block reads could perhaps be abstracted.

...
> static struct mem1394_dev * alloc_dev(struct device *dev)
> {
...
> 	spin_lock_irqsave(&mem1394_dev_list_lock, flags);
> 	list_add(&result->list, &mem1394_dev_list);
> 	spin_unlock_irqrestore(&mem1394_dev_list_lock, flags);

No need to disable interrupts here.

BTW, Linux' new mutex API (linux-2.6.16*/include/linux/mutex.h) could be 
used for mutual exlusion in non-atomic context too. But I don't know 
under which conditions a mutex, which is a light-weight sibling of 
semaphores, is preferrable over spin locks.

> static int mem1394_remove(struct device *dev)
> {
> 	struct mem1394_dev *pos, *found = NULL;
> 	unsigned long flags;
> 
> 	spin_lock_irqsave(&mem1394_dev_list_lock, flags);

Ditto.

> 	/* find correct entry. Is this correct?? */
> 	list_for_each_entry(pos, &mem1394_dev_list, list) {
> 		if (dev == pos->dev) {
> 			found = pos;
> 			break;
> 		}
> 	}
> 	if (!found) {
> 		spin_unlock_irqrestore(&mem1394_dev_list_lock, flags);
> 		return 0;
> 	}

container_of() could perhaps accomplish what you want. You might be able 
to omit mem1394_dev_list then.

...
> void mem1394_host_reset(struct hpsb_host *host)
> {
> 	/* TO BE DONE (or not?) */
> }

There could be read attempts started just before a bus reset occurs. 
These would fail because bus topology might change during bus resets. It 
would be nice to implement something to recover from this. Until such a 
functionality is added...

> static struct hpsb_highlevel mem1394_highlevel = {
> 	.name =		"mem1394",
> 	.host_reset =	mem1394_host_reset,
> };

...you don't need and should not provide an empty host_reset hook.

...
> #define to_mem1394_dev(cdev) container_of((cdev), struct mem1394_dev, cdev)

This is currently not used im mem1394.c. Also check 
linux/Documentation/CodingStyle chapter 11.

I haven't tested your driver yet but it looks like a very nice feature 
to add to Linux' 1394 stack. Thanks a lot.
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



