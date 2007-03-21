Message-ID: <46014D9D.8060107@s5r6.in-berlin.de>
Date: Wed, 21 Mar 2007 16:22:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] Make use of struct device_type.
References: <11744387151719-git-send-email-krh@redhat.com>	
	<4600FBC4.3060404@s5r6.in-berlin.de>
	<59ad55d30703210739s3c283eb4ob0159d20d1291312@mail.gmail.com>
In-Reply-To: <59ad55d30703210739s3c283eb4ob0159d20d1291312@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 3/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>>                 key = stack[--sp];
>>                 i = key & 0xffffff;
>>                 if (i >= ARRAY_SIZE(rom))
>>                         /* The reference points outside the standard
>>                          * config rom area, something's fishy. */
>>                         return -1;
>> ...
>>
>> What about Extended_ROM entries?
...
>> What's the better strategy here (short of full Extended_ROM support) ---
>> failing to read the ROM entirely or just skipping Extended_ROM entries?
> 
> I think the current "approach" (in quotes because I didn't really
> consider this issue) of just ignoring those entries is fine.

But there had to be a

		/* ignore Extended_ROM entries */
		if ((key & 0xff000000) == 0x9b000000)
			continue_somehow;

if you want to honor the basic part of the ROM.

> I've never seen a device with Extended_ROM entries, but if one such devices
> shows up, we can add the support.

I think so too.
-- 
Stefan Richter
-=====-=-=== --== =-=-=
http://arcgraph.de/sr/



