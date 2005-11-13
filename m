Message-ID: <4377888F.30502@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: remove speed map?
References: <436FB21F.5000009@s5r6.in-berlin.de> <43767A69.6020304@ict.tuwien.ac.at>
In-Reply-To: <43767A69.6020304@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 13 10:44:07 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>

Manfred Weihs wrote:
> Stefan Richter schrieb:
>>Some time ago I promised to implement support for nodes with link speed
>>< phy speed as well as for 1394b nodes with phy speed <> S800.
> 
> This would be a very valuable contribution. I remember some time ago
> (when I worked with 1394b nodes with phy speed=S200) I had to implement
> ugly workarounds to make working with these nodes possible.

The solution I have in mind wouldn't be quite beautiful. That's because 
I am convinced that there _is_ no truly elegant solution possible, at 
least not to determine 1394b phy speeds.

I plan to let nodemgr's ROM probe do also a speed probe. I already 
posted a preliminary patch: 
http://me.in-berlin.de/~s5r6/linux1394/work-in-progress/ieee1394-support-for-slow-links-or-slow-1394b-phys.2005-08-13.patch

[...]
> I worked on software that used the speed map from user space for
> several purposes. The company I developed this for does no more exist
> and this software is no more maintained, therefore I do not strongly
> fight for the speed map. But maybe other people also used the speed map,
> I do not know.

With the approach I have in mind, we can easily adjust the speed map 
entries for [local node, remote node A] and [remote node A, local node] 
for the affected types of hardware. My patch only lacks locking and CRC 
generation for this.

The other speed map entries, i.e. [remote node A, remote node B] would 
require more effort to adjust. Then we would really have to read the bus 
info blocks of all 1394 nodes at S100 _and_ we would have to read PHY 
port registers of all 1394b nodes.

Forced S100 reads would require a parallel implementation of hpsb_read.

> But I think, for sure it would be a good thing to have some function in
> user space (libraw1394) which tell the maximum speed that could used for
> communication with some node. So if the speed map does no more exist,
> there should be a possibility to access the internal list.

This would not be necessary (or even useful) for asynchronous 
communication since the ieee1394 core does not allow to override the 
core-internal speed for async transactions.

Isochronous communication is a different matter, especially if talkers 
_and_ listeners reside on remote nodes, or if 1394b phys != S800 reside 
between talker and listener. But in that case it should still be 
considered to implement the quite complex task to determine possible 
speeds outside of the kernel.

By the way, SPEED_MAP CSR entries >S400 were never standardized. 
Nevertheless Linux puts S800 entries in there at the moment. That's 
compliant though because Linux does not claim bus manager capability, 
therefore a valid speed map cannot be expected. :-) Anyway, I hope to 
implement bus manager contention eventually. Then the current SPEED_MAP 
CSRs would not be standards compliant anymore.
-- 
Stefan Richter
-=====-=-=-= =-== -==-=
http://arcgraph.de/sr/



