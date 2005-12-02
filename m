Message-ID: <4390022C.7010907@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca>
In-Reply-To: <20051202000708.GE5526@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 00:15:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>, Wolfgang Pfeiffer <roto@gmx.net>

Jody McIntyre wrote:
> On Wed, Nov 30, 2005 at 09:39:11AM +0100, Stefan Richter wrote:
>>I propose to
>>
>> - split nodemgr_do_irm_duties into (a) the CMC root node check and
>>   root holdoff flag stuff *before* bus info blocks are read, and (b)
>>   the announcement of broadcast channel and validity bit *after* bus
>>   info blocks were read,
> 
> I'd prefer not to do this unless absolutely necessary, in case we break
> something else by doing it.

2.6.13 and before: Read bus info blocks -> publish broadcast channel + 
validity bit -> force CMC root. --- The reset for the latter breaks 
recognition of many devices. (The change fixed it but I still need to 
have a really good look at our ROM caching code to find or rule out 
potentially remaining bugs.)

2.6.14: Publish broadcast channel + validity bit -> force CMC root -> 
read bus info blocks. --- That change revealed the weakness of this 
SYM13FW501 based device.

My proposal: Force CMC root -> read bus info blocks -> publish broadcast 
  channel and validity bit.

If we put the BC channel stuff after reading of bus info blocks, we have 
the *same* as 2.6.13 and before in this respect. Only the force-CMC-root 
bus reset will then remain as first action taken by nodemgr after a bus 
reset. IMO it is the sanest strategy to perform the bus reset first.

Moreover, as soon as we implement gap count optimization, there will be 
even more of bus resets triggered by nodemgr. Again, IMO this should 
happen before ROM reading starts. (I hoped to implement gap count 
optimization before the end of the year. However I am not sure what to 
do first: SBP-2 transactions in non-atomic context; or bus manager 
contention plus gap count optimization. Probably the former.)

>> - in addition, don't broadcast-write the broadcast channel but rather
>>   write it individually to each isochronous capable node, but *not* to
>>   async-only nodes like most SBP-2 devices.
> 
> We could also make sure each node implements BROADCAST_CHANNEL by doing
> a read request to the register before sending the new BROADCAST_CHANNEL
> (compliant nodes will have a 1 as the most significant bit; noncompliant
> nodes will have a 0 or will return a read error.)  I don't know if this
> is worth the effort or not.  The standard doesn't say it's necessary.

Will it be safe with those whacky SBP-2 bridges to read 
BROADCAST_CHANNEL when they didn't like to have it written? :-)

> As an aside, writing BROADCAST_CHANNEL to other nodes is a "may", not a
> "must" in the standard so we don't have to do it in the first place.

Correct.

> OSX 10.4 does not do it. 

How do you know that? By looking at the code, or by logging incomig 
requests on a Linux node? If the latter, make sure it wasn't handled 
transparently by hardware, thus did not involve the low-level driver's 
interrupt handler.

> But we've been doing it all along so we may as well continue.

I agree. Note how 1394a prescribes how to determine 1394a compliance of 
the IRM: Contenders "shall" perform "at least one of the following 
tests": Receipt of a write request to BROADCAST_CHANNEL which sets the 
validity bit to one, or successful read transaction on the IRMs 
BROADCAST_CHANNEL, finding the validity bit.

Since this clause of 1394a suggests that only one of the tests needs to 
be implemented (contrary to the "may notify other nodes..." wording 
right before this clause), we better keep this functionality.
-- 
Stefan Richter
-=====-=-=-= ==-- ---=-
http://arcgraph.de/sr/



