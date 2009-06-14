Message-ID: <4A34D871.7030708@s5r6.in-berlin.de>
Date: Sun, 14 Jun 2009 13:01:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: use more outbound tlabels
References: <tkrat.e2bb42d0db655b15@s5r6.in-berlin.de>
	<20090614103656.GT6540@sliepen.org>
In-Reply-To: <20090614103656.GT6540@sliepen.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Guus Sliepen <guus@sliepen.org>
Cc: linux1394-devel@lists.sourceforge.net

Guus Sliepen wrote:
> On Sun, Jun 14, 2009 at 11:44:24AM +0200, Stefan Richter wrote:
> 
>> This appears to be a typo.  Tlabel is a 6 bits wide datum; we should
>> wrap it after 63 rather than 31.
> [...]
>> -	card->current_tlabel = (card->current_tlabel + 1) & 0x1f;
>> +	card->current_tlabel = (card->current_tlabel + 1) & 0x3f;
>>  	card->tlabel_mask |= (1 << tlabel);
> 
> But tlabel_mask is an int, so it can only hold 32 bits. Shouldn't it be
> uint64_t then?

Argh, you are right.  Thanks for checking.

I totally missed that since I currently only run x86-64 after my x86-32 
box died.  I will set up a 32 bit box again but this may take a while...
-- 
Stefan Richter
-=====-==--= -==- -===-
http://arcgraph.de/sr/



