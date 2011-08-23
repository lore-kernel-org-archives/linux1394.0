Message-ID: <4E53A369.1090507@bootc.net>
Date: Tue, 23 Aug 2011 13:56:09 +0100
From: Chris Boot <bootc@bootc.net>
MIME-Version: 1.0
Subject: Re: sbp2.c and Unit_Characteristics / ORB_size
References: <4E538C0A.4030807@bootc.net> <20110823143105.2dd42bc2@stein>
In-Reply-To: <20110823143105.2dd42bc2@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 23/08/2011 13:31, Stefan Richter wrote:

[snip]
>> but if a target were to come along with a fetch size of, say, 32
>> quadlets, we might run into trouble.
> Right; mostly the danger is that the OHCI does not have access to the
> trailing part of the fetch size if there is an IOMMU present.

Yes this was my primary concern. What happens in such a case?

>> Has this been ignored for any reason?
> Yes, it has been ignored with great deliberation for the single reason of
> sheer laziness.

I completely understand the sentiment. :-)

>> Is there something I'm missing here?
> At most this:
> http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/sbp2.c#L40
> I now copied this item to
> https://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-sbp2
>
> There is a bit more to the issue; CPU data and DMA data should not be
> mixed in the sbp2 struct types and should be slab-allocated separately.

Good to know, thanks.

Chris



