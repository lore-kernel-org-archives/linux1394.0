Message-ID: <464318B4.3090401@redhat.com>
Date: Thu, 10 May 2007 09:05:56 -0400
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 4/9] Add a comment to describe why we split the sg list.
References: <11787529952207-git-send-email-krh@redhat.com>
	<11787530023454-git-send-email-krh@redhat.com>
	<11787530031570-git-send-email-krh@redhat.com>
	<11787530031450-git-send-email-krh@redhat.com>
	<4642DD0B.2060802@s5r6.in-berlin.de>
In-Reply-To: <4642DD0B.2060802@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>>  	 * Convert the scatterlist to an sbp2 page table.  If any
>> -	 * scatterlist entries are too big for sbp2 we split the as we go.
>> +	 * scatterlist entries are too big for sbp2 we split the as we
>                                                              ^^^^
>                                                              them

Ugh, I often forget 'n' in then and 'm' in them... wonder why...

>> +	 * go.  Even if we ask the SCSI layer to not give us sg
>> +	 * elements larger than 65535 bytes, dma_map_sg() can join
>> +	 * some entries to optimize the mapping.
>=20
> How about "[...] Even when we ask the block I/O layer to not give us sg
> elements larger than 65535 bytes, some IOMMUs may merge sg elements
> during DMA mapping, and Linux currently doesn't prevent this."

That's fine.

thanks,
Kristian




