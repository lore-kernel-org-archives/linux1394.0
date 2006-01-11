Message-ID: <43C5872E.2090905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] eth1394: endian annotations
References: <b6fcc0a0601111240j64309ba0t7ee73b069e3289a1@mail.gmail.com>
In-Reply-To: <b6fcc0a0601111240j64309ba0t7ee73b069e3289a1@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 11 14:32:10 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexey Dobriyan <adobriyan@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>, linux1394-devel@lists.sourceforge.net

Alexey Dobriyan wrote:
> On Wed, Jan 11, 2006 at 07:17:05PM +0100, Stefan Richter wrote:
>>What is it what your patch is doing? (I honestly don't know.)
> 
> It adds endian annotations which sparse(1) understands.

Ah, thanks.

...
>>>-		dest_hw = ~0ULL;  /* broadcast */
>>>+		dest_hw = cpu_to_be64(~0ULL);  /* broadcast */
...
>>Does this have an effect?
> 
> Yes. This change shuts up a warning. I'm not sure if sparse should
> understand that all-ones is OK regardless of endianness. Right now it
> doesn't. Al?

If the warning is pointless, then sparse should be improved rather than 
dead code be introduced.

Or does sparse actually warn about the assumption that 0ULL is as wide 
as u64 dest_hw? Then the above modification only masks a mistake but 
does not fix it.

>>>@@ -1306,7 +1306,7 @@ static int ether1394_write(struct hpsb_h
>>>
>>>static void ether1394_iso(struct hpsb_iso *iso)
>>>{
>>>-	quadlet_t *data;
>>>+	__be32 *data;
>>
>>I don't think the interface between eth1394 and the Linux IEEE 1394
>>stack should be touched.
> 
> It isn't. gcc sees __be32 as u32. quadlet_t is also u32. sparse sees
> __be32 as __be32 and does more checks.

It is not an issue about which underlying types quadlet_t and __be32 
*currently* resolve to. It is an issue of using defined types 
consistently throughout the subsystem, and of understanding defined 
types as part of subsystem programming interfaces.

>>Why do you mix annotated and plain data types in packed structs?
> 
> I haven't done the rest of drivers/ieee1394/ so they will or will not
> change. It's a start of removing noise there.

Well, OK, I did not understand the nature of your patch.

>>>--- a/drivers/ieee1394/ieee1394_core.h
>>>+++ b/drivers/ieee1394/ieee1394_core.h
>>>@@ -55,7 +55,7 @@ struct hpsb_packet {
>>> 	 * also guaranteed to be DMA mappable.
>>> 	 */
>>> 	quadlet_t *header;
>>>-	quadlet_t *data;
>>>+	__be32 *data;
>>> 	size_t header_size;
>>> 	size_t data_size;
>>
>>Did you check where and how hpsb_packet is used?
> 
> Yes. The only reference to ->data I can find is
> 
> 	p->data = ((quadlet_t*)skb->data) - 2;
> 	p->data[0] = cpu_to_be32((priv->host->node_id << 16) |
> ETHER1394_GASP_SPECIFIER_ID_HI);
> 	p->data[1] = __constant_cpu_to_be32((ETHER1394_GASP_SPECIFIER_ID_LO
> << 24) | ETHER1394_GASP_VERSION);

hpsb_packet.data occurs also in dv1394, ieee1394_core, 
ieee1394_transactions. It also occurs to less extent in ohci1394, 
pcilynx, raw1394 (they basically cast it to void*).

The data section of a FireWire packet is a series of quadlets, which is 
why the struct member was defined that way. :-)

If you go through the whole 1394 stack to make it clean from sparse's 
point of view, consider for example to change the definition of 
quadlet_t instead of the type of numerous variables and struct members. 
As far as I recall from the parts of the stack I am familiar with, 
quadlet_t variables and struct members are generally expected to hold 
IEEE 1394 byte ordered data, i.e. big endian data.

>>Again, I don't think
>>the interface between eth1394 and the Linux IEEE 1394 stack should be
>>touched.
> 
> That's not what I'm doing.

Yes you are. ;-)

If you need to touch the core of Linux' 1394 subsystem (and maybe other 
layers of the subsystem) in order to make eth1394 sparse-clean, then you 
or somebody else has to complete the work for the whole subsystem and 
submit it as a consistent series of patches. The patch to 
eth1394.[ch]+ieee1394_core.h _alone_ does not look ready to be merged, IMO.

Nevertheless, thanks for looking into it and explaining it. BTW, I know 
there are still endianess bugs in the 1394 stack --- but these are only 
omissions to convert from 1394 byte order to host byte order within 
debug printk's, making those debug logs a little bit harder to read. (Or 
more interesting to read, depending on the reader's mindset.)
-- 
Stefan Richter
-=====-=-==- ---= -=-==
http://arcgraph.de/sr/



