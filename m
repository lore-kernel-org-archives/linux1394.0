Message-ID: <517DF540.4080506@sakamocchi.jp>
Date: Mon, 29 Apr 2013 13:21:20 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH 1/4] Rename functions, structure and member name for AMDTP
References: <1367125334-446-1-git-send-email-o-takashi@sakamocchi.jp>
	<1367125334-446-2-git-send-email-o-takashi@sakamocchi.jp>
	<517D1B96.3070304@ladisch.de>
In-Reply-To: <517D1B96.3070304@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

Clemens,

Thanks for your review.

 > Please adjust the indentation in such cases.

OK. I check whole indentation of arguments in functions and rewrite if 
needed.


Regards

Takashi Sakamoto
o-takashi@sakamocchi.jp

(Apr 28 2013 21:52), Clemens Ladisch wrote:
> Takashi Sakamoto wrote:
>> This patch rename some functions, structure and member name to reuse them
>> in both AMDTP receive and AMDTP transmit stream.
>
>> +++ b/sound/firewire/amdtp.c
>
>> -int amdtp_out_stream_init(struct amdtp_out_stream *s, struct fw_unit *unit,
>> -			  enum cip_out_flags flags)
>> +int amdtp_stream_init(struct amdtp_stream *s, struct fw_unit *unit,
>> +			  enum cip_flags flags)
>
> Please adjust the indentation in such cases.
>
>
> Regards,
> Clemens




