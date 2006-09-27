Message-ID: <451AAF5A.50303@s5r6.in-berlin.de>
Date: Wed, 27 Sep 2006 19:05:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
	<200609270026.30176.dan@dennedy.org>
In-Reply-To: <200609270026.30176.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Tuesday 26 September 2006 01:36, Stefan Richter wrote:
>> What if we deny async read/write/lock access by default but enable it
>> (for address ranges or totally) if a device was bound to the raw1394
>> driver?
...
> However, I do not see a way 
> to directly use raw1394_id_table without iterating over devices to find the 
> one matching by nodeid. I am still invoking driver_find_device()
...

I had a brief look if there could be a useful lookup function exported
from nodemgr but wasn't satisfied with what I found on first take.
Still, this will involve iterations over lists anyway.

>> Of course this would make unprivileged access impossible until nodemgr
>> finished rescanning the node after each bus reset, or with
>> ieee1394.disable_nodemgr=1.
> 
> The only problem I forsee is the timing between nodemgr and protocol libs on 
> bus reset. The libs are not doing anything on reset, but the apps using the 
> libs could be using the libs immediately. As long as raw1394 returns EAGAIN 
> during reset pending nodemgr completion, libavc1394, librom1394, libice61883, 
> and libdc1394 will act appropriately. I know raw1394 does not check 
> in_bus_reset, but lower levels do. So, I am not yet sure if EAGAIN will be 
> issued in that situation.

We actually have to check for hpsb_node_entry_valid(). Only this tells
us if a node's identity was confirmed by nodemgr after a bus reset.

So it all comes with costs. Therefore a security-wise weaker but simpler
to code static check shouldn't be ruled out yet. I will probably need a
few days until I can check the SBP-2 target agents' address spaces
around here.
-- 
Stefan Richter
-=====-=-==- =--= ==-==
http://arcgraph.de/sr/



