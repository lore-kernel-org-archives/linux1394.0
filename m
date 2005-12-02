Message-ID: <439074AC.3070307@ai.sri.com>
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca> <4390022C.7010907@s5r6.in-berlin.de> <43900C53.9050802@s5r6.in-berlin.de>
In-Reply-To: <43900C53.9050802@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 08:23:03 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

I have also come across some AVC devices that do not accept broadcast 
writes gracefully, i.e., they hang.  If there could be a runtime switch 
for turning off broadcast writes, that would be great...

Cheers --Kurt

Stefan Richter wrote:
> I wrote:
> 
>> My proposal: Force CMC root -> read bus info blocks -> publish 
>> broadcast  channel and validity bit.
>>
>> If we put the BC channel stuff after reading of bus info blocks, we 
>> have the *same* as 2.6.13 and before in this respect. Only the 
>> force-CMC-root bus reset will then remain as first action taken by 
>> nodemgr after a bus reset. IMO it is the sanest strategy to perform 
>> the bus reset first.
> 
> 
> PPS: I can see only one reason why 2.6.13 and before first read bus info 
> blocks, then performed the reset. The check of CMCapability of the root 
> node requires to read its bus options field of the bus info block. 
> (Except if some other tricks would be implemented, like check for 
> cycle-start timeout events from the local link layer controller, which 
> could have other reasons though.)
> 
> Of course it was somewhat lazy to wait until the whole bus info blocks 
> from all nodes were read if only one quadlet from one node is necessary. 
> Also, it was awkward to first read all bus info blocks, then decide that 
> a bus reset was needed, then read all the bus info blocks again.
> 
> However this is only loosely related to the matter at hand. (Avoid to 
> write to 1394a-2000's BROADCAST_CHANNEL register on remote 1394-1995 
> link layer controllers, which I suppose SYM13FW501 to be, or more 
> easily, don't write it to nodes which are not isochronous capable.)



