In-Reply-To: <20050413233220.GG1111@conscoop.ottawa.on.ca>
References: <20050413230113.GE1111@conscoop.ottawa.on.ca> <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com> <20050413233220.GG1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0 (Apple Message framework v728)
Message-Id: <7D60910E-9D0B-4253-A4DE-3B9B3ECD5D8C@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 16:44:51 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Well, if someone can physically access your computer in the first  
place...

The FireWire stack in Mac OS checks for an Open Firmware setting and  
disables physical access accordingly.

I found these pages:

http://pacsec.jp/advisories.html
http://rentzsch.com/macosx/securingFirewire

Is there some specific ppc64 hardware you're trying to support?

.n

On Apr 13, 2005, at 4:32 PM, Jody McIntyre wrote:

> On Wed, Apr 13, 2005 at 04:19:50PM -0700, Niels wrote:
>
>
>>> I'm also a little concerned that we use OHCI's physical DMA in the
>>> first
>>> place.  Does anyone know the history or rationale behind this?
>>>
>>>
>>
>> To get maximum performance out of FireWire devices with minimum CPU
>> usage? (FireWire devices can transfer data directly to and from the
>> RAM of another device with no CPU intervention.)
>>
>> Is that your question or did I misunderstand?
>>
>
> Yes, but isn't that a massive security hole, or am I missing  
> something?
> Letting any node on an ieee1394 bus access local memory directly seems
> like a bad idea to me, at least on a computer.
>
> Jody
>
>
>>
>>
>> Niels Gabel -- FireWire CPU Software
>> Apple Computer, Inc.
>>
>
> -- 
>




