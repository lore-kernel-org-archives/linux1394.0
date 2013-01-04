Message-ID: <50E6A110.7050300@bootc.net>
Date: Fri, 04 Jan 2013 09:29:52 +0000
From: Chris Boot <bootc@bootc.net>
MIME-Version: 1.0
Subject: Re: Is physical dma going away?
References: <CAObL_7Fc86hUqonJY5ou9tn41Wv9YYayUZVCk+H48PNFsaU3jg@mail.gmail.com>
	<f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
In-Reply-To: <f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Andrew Lutomirski <luto@mit.edu>, linux1394-devel@lists.sourceforge.net

On 04/01/13 08:53, Clemens Ladisch wrote:
> Andrew Lutomirski wrote:
>> Are there any plans to make SBP-2 work without physical DMA
> Yes (without any definite time frame).
>
>> and to then disable physical DMA completely?
> Not by default; it's too useful an optimization.
>
> But we should think about in what circumstances physical DMA can be
> enabled safely. It is ultimately impossible to differentiate between
> real storage devices and attack devices (because a full SBP
> implementation could be added), but if we assume that the user would not
> choose to access the device, and that no automatic indexer tries the
> same, and that the attacker has no
> login (possibly left open) on the
> machine, it might be possible to enable DMA only after some amount
> of data has been transferred successfully.

Doesn't the presence (and use) of an IOMMU such as Intel's VT-d make 
physical DMA over Firewire much safer? Essentially you would only allow 
through the IOMMU those physical addresses that should be accessed by 
the firewire card, so an attacker would be unable to access anything else?

If so, perhaps some pressure should be put on distributions to enable 
IOMMU by default when it is present - I know Debian disables it by 
default, for example.

Cheers,
Chris

-- 
Chris Boot
bootc@bootc.net




