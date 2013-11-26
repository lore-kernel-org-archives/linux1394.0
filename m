Message-ID: <52947F00.9010306@sakamocchi.jp>
Date: Tue, 26 Nov 2013 19:59:12 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH 07/17] firewire-lib: give syt value to handle_out_packet()
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
	<1385186884-8259-8-git-send-email-o-takashi@sakamocchi.jp>
	<52936C78.1050204@ladisch.de>
In-Reply-To: <52936C78.1050204@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

(Nov 26 2013 00:27), Clemens Ladisch wrote:
>> +	for (i = 0; i < packets; ++i) {
>> +		syt = calculate_syt(s, ++cycle);
>>   		handle_out_packet(s, ++cycle);
>> +	}
>
> The syt is thrown away, and cycle is incremented twice.

Yes. This is my fault to create patches...

> ... I'll review the other patches later.

Thank you


Takashi Sakamoto




