Message-ID: <3F788732.8090707@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Incremental Bus Scan
References: <3F7765DB.1010801@bitplanet.net> <1064798102.3556.123.camel@dell>
In-Reply-To: <1064798102.3556.123.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 29 12:27:02 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> Kristian,
> Sounds like an interesting idea.  However, I do have a couple questions
> and thoughts that I want to bring up.

Hi Steve,

Thanks for your feedback, you raise some good points and I'll try to 
answer below.

> - When comparing topologies, how do you handle changes in the root
> node?  If a single device is added to a bus with several nodes, the root
> node should stay the same, but if 2 buses with multiple nodes are
> joined, some devices will experience a root node change.  One
> possibility is to ignore the parent/child distinction of connected ports
> and build a kind of virtual node tree with the local node as the root. 
> That way the topology comparisons will be immune to root node changes.

There is really no difference between the two situations you describe - 
a single node is the root of its own one-node-bus.  The algorithm does 
what you suggest: the two graphs are iterated in parallel starting from 
the local node in each graph.  In effect the topology graphs are 
re-rooted at the local node.  An important result of the algorithm is 
that we discover new node IDs after bus reset - whether the bus reset 
was caused by a hotplug event or a software initiated reset to force a 
root node change.

> - What about when a bus reset is the result of a node's ConfigROM
> changing?

Yes, this should be handled.  What I had in mind was to use the 
initiator bit in the self ID packets to discover who initiated the 
reset.  We need to re-read the bus-info block from that node, and if the 
config rom generation has changed, we re-read the entire config rom.

> - What about multiple causes of bus resets (admittedly rare), like a
> ConfigROM change and hot plug event?

The design I am planning to implement is a two-phase design: the first 
phase will run in irq context, called from the hpsb_bus_reset() 
notification callback.  This part builds the new topology graph and 
speed map, and compares the new graph with the old graph.  The 
comparison only updates new node IDs and detects new devices, lost 
devices, and the device who initiated the reset.  These devices are put 
in an event queue for the nodemgr thread, which is the second phase. 
This first processing of the self IDs doesn't involve I/O or anything 
that blocks, so it will be done entirely in the irq handler and finish 
quickly.  So, it is very unlikely that this phase will see a recursive 
bus reset.  Even so, a bus reset still could occur while we are 
processing the self IDs.  Since we at this point are running in the 
interrupt handler with interrupts disabled, the actual IRQ won't bother 
us, but the self ID DMA buffer will get overwritten while we are using 
it.  Fortunately, the OHCI standard describes a mechanism for reading 
out the self IDs in an atomic, consistent way (see section 11.2 in the 
OHCI spec).

The second phase is the nodemgr thread, which pulls out the devices from 
the queue and does the device probing as usual.  This will still run in 
a kernel thread, but now the rest of the bus scan isn't blocked while we 
read the config rom. If a new bus reset happens, the node ID of the 
device we are probing will be updated by the graph comparison algorithm 
and the probe code won't even notice.

The only weak point I can think of is the case where you unplug one 
device and plugs another one back in before we handle the first bus 
reset interrupt.  Then the algorithm would think that nothing has 
changed, except maybe for new node IDs.  Except, you can't physically 
unplug+plug that fast... what, sub-milisecond plug-action? :-)

> - IEEE 1394a-2000 introduced the generation field in the bus info block
> of the ConfigROM.  This can be used to determine if the rest of the
> ConfigROM needs to be read again due to a change or if it is the same as
> before the bus reset.

Yes, see above.  We use the config rom generation to determine if we 
need to re-read the config rom of the node that initated the bus reset.

> I think that at a minimum, the bus info block of each node will need to
> be read after each bus reset just to be certain that the ConfigROMs have
> not changed.

This shouldn't be necessary - if a node changes its config rom and 
initiates a bus reset to advertise it this new algorithm will still 
discover it.  If a node changes its config rom and doesn't initate a bus 
reset, we wouldn't find out with the old scheme anyway.

> These are just a couple thoughts that came to my mind.  I think overall,
> what you propose will be an improvement in more that one area.

Yeah, I hope so too.  Again, thanks for the input.

regards, Kristian

> Steve Kinneberg
> 
> 
> On Sun, 2003-09-28 at 15:51, Kristian Høgsberg wrote:
> 
>>Hi all,
>>
>>I would like to introduce the incremental bus scan algorithm to you. The 
>>general idea of this technique is to use the self IDs to deduce changes 
>>in topoplogy and node IDs after bus resets, without re-reading GUIDs 
>>from the other node.  The effect is that we eliminate all bus traffic 
>>after bus reset, except for probing newly attached nodes.  By separating 
>>the node ID update from the device discovery, the discovery becomes more 
>>robust and we can defer it a few seconds so that things settle down.
>>
>>I have described the technique in more detail here
>>
>>	http://bitplanet.net/bus-scan
>>
>>and there is a userspace demo-program that you can download. The program 
>>is under the same BSD-license as the csr1212 files - I think it was a 
>>nice idea to put the csr1212 files under that license so I did the same 
>>with this example code.
>>
>>The next step for me is to integrate this with the Linux 1394 drivers. 
>>This will mean big changes to core parts of the stack - all the self ID 
>>handling and speed map calculation in ieee1394_core.c will be replaced, 
>>and the lower parts of the nodemgr must be rewritten.  The new, shiny 
>>sysfs integration (which is pretty cool!) will be untouched, as will 
>>upper and lower level drivers.  I suggest that this work takes place on 
>>a branch, and then we merge it into trunk once it is sufficiently mature.
>>
>>Once in place, the data structure created by the algorithm, will allow 
>>us to calculate proper 1394b speed maps, as well as max hop count, which 
>>is used for gap count optimization.
>>
>>Please tell me what you think,
>>
>>Kristian




