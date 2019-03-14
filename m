Subject: Re: [PATCH] firewire: mark expected switch fall-throughs
References: <20190211180356.GA27613@embeddedor> <20190314110038.7ef825de@kant>
From: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
Message-ID: <b7451b1f-d770-5173-8af7-468491ccafd5@embeddedor.com>
Date: Thu, 14 Mar 2019 13:42:14 -0500
MIME-Version: 1.0
In-Reply-To: <20190314110038.7ef825de@kant>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Kees Cook <keescook@chromium.org>, Mathieu Malaterre <malat@debian.org>



On 3/14/19 5:00 AM, Stefan Richter wrote:

[..]

>> diff --git a/drivers/firewire/core-iso.c b/drivers/firewire/core-iso.c
>> index 35e784cffc23..7e5c98840b80 100644
>> --- a/drivers/firewire/core-iso.c
>> +++ b/drivers/firewire/core-iso.c
>> @@ -308,7 +308,7 @@ static int manage_channel(struct fw_card *card, int irm_id, int generation,
>>  			if ((data[0] & bit) == (data[1] & bit))
>>  				continue;
>>  
>> -			/* 1394-1995 IRM, fall through to retry. */
>> +			/* fall through - to retry for 1394-1995 IRM */
> 
> If you don't mind, I will apply your patch with a different wording of this
> comment:
> 
> 			/* fall through - It's an 1394-1995 IRM, retry. */
> 
> I'll mark my modification to your patch in the signed-off-by-tag.
> 

Sure. That's fine with me.

Thank you.
--
Gustavo




