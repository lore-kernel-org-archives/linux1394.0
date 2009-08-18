Message-ID: <4A8A5DC5.5070401@s5r6.in-berlin.de>
Date: Tue, 18 Aug 2009 09:52:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
	<F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
In-Reply-To: <4A89B241.7000004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> When the bus topology changes, node representations which stay there 
> (because firewire-core re-discovered the node) keep their %d number, and 
> udev does not remove their device file.
> 
> Among else this means [...] that the local node's device file does not
> go away before the entire bus goes away.
[...]
>> and then some sort of consistent dev file for each enumerated node 
>> (maybe something like /dev/fw<guid> and /dev/fw<guid>.<unit>),
> 
> Udev helpers can implement any device file naming policy imaginable (or 
> any symlink naming policy).  However, enhanced names by themselves won't 
> help libraw1394 anyway because libraw1394 is too low-level.  Libraw1394 
> doesn't actually support the notion of a node, it only talks to a bus.

To expand on the last sentence:

   - With the raw1394 kernel API, requests are sent to a bus, and they 
carry a tuple of destination node ID and bus generation.  Userspace must 
make sure that it inserts the correct node ID and generation of the 
intended destination node.

   - With the firewire-cdev kernel API, requests are sent to a /node/ 
(the node to which the character device file belongs).  Userspace only 
passes a bus generation along with the request (the generation in which 
request and response are valid).  The kernel inserts the correct node ID 
into the request packet.  Userspace doesn't need to know of node IDs and 
how they change from bus generation to bus generation.

So, the firewire-cdev kernel API is higher-level than the raw1394 kernel 
API, and still higher-level than the libraw1394 userspace API which is 
only a thin layer over the raw1394 kernel API.  The level of abstraction 
governs who has to track topology and evaluate topology data:

Old stack:
   - raw1394 doesn't care for topology, libraw1394 doesn't care either.
     libraw1394 API users need to track topology.

New stack:
   - libraw1394 API users track topology because the API forces them to
     do so.
   - kernel tracks topology and provides abstractions of nodes.
   - libraw1394's juju backend now needs to track topology too, in order
     to translate back from node ID (low level, from API user) to node
     (higher level, in the kernel API).

So, there is considerable duplication of effort.  Actually, we had lots 
of duplicated effort with the old stack already:  Each and every 
libraw1394 API user needs to implement some sort of node detection/ 
re-detection/ topology tracking --- even though the ieee1394 base driver 
already detects and rediscovers nodes in its nodemgr component.  Yet 
raw1394 ignores nodemgr completely because nodemgr was designed and 
implemented way /after/ raw1394 AFAIR.  I think there were discussions 
whether to enhance raw1394 by lifting it on a higher level and use 
nodemgr's functionality, but such a project was never set in motion --- 
until Kristian came up with his new alternative driver stack.

So, the firewire-cdev kernel API basically fixes shortcomings of 
raw1394's kernel API.  Alas we are a little bit late with those fixes 
--- there is already a whole lot of application programs which work with 
libraw1394 v1...v2's very low level of abstraction.  Hence we have to 
live with the need to translate from low to higher level in libraw1394's 
juju backend.

At the moment, there is a single example where the fix of moving the 
kernel API to a higher level is being leveraged:  libdc1394 contains a 
backend which directly accesses firewire-cdev when running on the new 
stack (video1394 + libraw1394 when running on the old stack).
-- 
Stefan Richter
-=====-==--= =--- =--=-
http://arcgraph.de/sr/



