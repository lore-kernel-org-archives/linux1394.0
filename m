Message-ID: <4F66F5ED.2090206@ladisch.de>
Date: Mon, 19 Mar 2012 10:01:33 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 7/7] firewire: allow explicit flushing of iso packet
	completions
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
	<4F6622CC.4080704@ladisch.de> <4F66242F.8090504@ladisch.de>
	<20120318224922.33d93f74@stein>
In-Reply-To: <20120318224922.33d93f74@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I looked through patches 1/7...7/7, smoke-tested them with coriander/
> firedtv/ jackd/ kino/ snd-dice, ... committed the series to the branch
> "iso-flush" at linux1394.git ...

The important patches (6+7) aren't used by current code (expect maybe
FFADO when using period sizes larger than 1024; I didn't test that).

> On Mar 18 Clemens Ladisch wrote:
>> +++ b/drivers/firewire/core-iso.c
>>
>> +int fw_iso_context_flush_completions(struct fw_iso_context *ctx)
>> +{
>> +	return ctx->card->driver->flush_iso_completions(ctx);
>> +}
>> +EXPORT_SYMBOL(fw_iso_context_flush_completions);
>
> Folks might ask though what the unused EXPORT_SYMBOL is about.

Oops, I added this somewhat unconsciously.  :)

> Do you expect a user of this symbol to show up on one or another
> development repo in a not so distant future?

Yes, but probably not in time for 3.4.


Regards,
Clemens



