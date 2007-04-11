Message-ID: <461D54A1.7070903@s5r6.in-berlin.de>
Date: Wed, 11 Apr 2007 23:35:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/5] Byteswap iso header so all headers are presented
	as be32.
References: <1176243080579-git-send-email-krh@redhat.com>	
	<461D4C2C.3090307@s5r6.in-berlin.de>	
	<59ad55d30704111409o5424db4el6e7dc8ab5aeb7bcd@mail.gmail.com>
	<59ad55d30704111417p106e5f54w47c599375fd151cd@mail.gmail.com>
In-Reply-To: <59ad55d30704111417p106e5f54w47c599375fd151cd@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 4/11/07, Kristian Høgsberg <krh@bitplanet.net> wrote:
>> On 4/11/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> > Kristian Høgsberg wrote:
>> > > +             *(u32 *) (ctx->header + i) = __swab32(*(u32 *) (p + 4));
>> >
>> > ctx->header and thus ctx->header + i is just a void *, therefore per se
>> > unaligned.  Wouldn't *(u32 *)address require a 4-byte aligned address on
>> > some architectures?  [At least *(u64 *) requires 8-byte alignment on
>> > some architectures.]  If so, do you guarantee that the memory hanging
>> > off ctx->header is always 4-byte aligned?
>>
>> You're right, ctx->base.header_size is supposed to always be a
>> multiple of four bytes, but I don't actually check for that anywhere.
>> There should be a check like this in fw-device-cdev.c:
>>
>>   if (request.header_size & 3)
>>     return -EINVAL;
> 
> Oops, I was looking at an older tree; this check is already there,
> line 682 in fw-device-cdev.c.

OK; therefore i is always a multiple of 4.  And ctx->header itself is
obviously a multiple of 4 too, as it starts out as
	ctx->header = (void *) __get_free_page(GFP_KERNEL);
in ohci_allocate_iso_context.  What a relief.  :-)
-- 
Stefan Richter
-=====-=-=== -=-- -=-==
http://arcgraph.de/sr/



