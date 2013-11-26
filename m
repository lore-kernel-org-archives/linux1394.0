Message-ID: <52946ED0.8090203@sakamocchi.jp>
Date: Tue, 26 Nov 2013 18:50:08 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH 02/17] firewire-lib: Add macros instead of fixed value
	for AMDTP
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
	<1385186884-8259-3-git-send-email-o-takashi@sakamocchi.jp>
	<52936C44.7070606@ladisch.de>
In-Reply-To: <52936C44.7070606@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Hi Clemens,

(Nov 26 2013 00:27), Clemens Ladisch wrote:
> Takashi Sakamoto wrote:
>> This patch adds some macros instead of fixed value for AMDTP in IEC 61883-6.
>> These macros will also be used by followed patches.
>
>> +++ b/sound/firewire/amdtp.c
>
>> +/*
>> + * Audio and Music transfer protocol specific parameters
>> + * only "Clock-based rate controll mode" is supported
>                               ^^^^^^^^
>                               control

OK. It's my typo.

>> -		return 0xffff; /* no info */
>> +		return CIP_SYT_NO_INFO; /* no info */
>
> The comment is now superfluous.

Oops. I forget to remove it when I applied git-rebase to include my 
patch about empty packet...

Thank you.


Takashi Sakamoto
o-takashi@sakamocchi.jp




