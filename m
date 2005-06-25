Message-ID: <42BDDAA7.1000809@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
References: <200506252152.j5PLqVMV012561@einhorn.in-berlin.de> <20050625215735.GI30169@phunnypharm.org>
In-Reply-To: <20050625215735.GI30169@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 15:30:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Sat, Jun 25, 2005 at 11:52:29PM +0200, Stefan Richter wrote:
>> This seems to affect quite many devices, even ones that are supposed to
>> be 1394a-2000 compliant. [...] In case of generation == 0x0, we cannot
>> assume that the ROM did not change.
> 
> Then maybe we need something more.

Agreed. Node updates should be optimized as far as possible _especially_ 
in case of SBP-2 devices.

> Possibly, the nodemgr in cases where it
> does reread the rom because of being 0x0, it should read the new rom to a
> tmp place, and then compare it to the old rom it read last time. Only
> then, if things really did change, should it cause reprobes of protocol
> drivers.

Sounds good to me.

Another---cheaper, but not really correct---strategy would be to re-read 
the ROM if its generation is 0 and there was no protocol driver bound to 
the device yet. (I already mentioned that thought in the other thread.) 
This should achieve the desired effect for 99.9% of all SBP-2 devices. 
It would be cheaper WRT 1394 bus bandwidth, total time to complete all 
updates, and kernel memory footprint.
-- 
Stefan Richter
-=====-=-=-= -==- ==-=-
http://arcgraph.de/sr/



