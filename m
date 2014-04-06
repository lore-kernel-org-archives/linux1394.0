Message-ID: <534154A2.8030607@sakamocchi.jp>
Date: Sun, 06 Apr 2014 22:20:34 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH 18/44] fireworks: Add connection and stream management
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-19-git-send-email-o-takashi@sakamocchi.jp>
	<533DCB08.3040404@ladisch.de> <533EC039.7080907@sakamocchi.jp>
	<533ECA22.5010509@ladisch.de>
In-Reply-To: <533ECA22.5010509@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Clemens

(Apr 5 2014 00:05), Clemens Ladisch wrote:
> It must be called when the driver is disconnected normally (I guess in
> snd_efw_stream_destroy_duplex), or when driver amdtp_stream_init() has
> succeeded but driver loading aborts due to some other error.
>
>> is it due to reference counter of firewire unit? (fw_unit_get/put)
>
> Yes, and any other resources it might have allocated.

Oops. Indeed. And all of patches which I've posted don't include 
amdtp_stream_destroy()! I completely forgot it, for a long time...

Thanks for your indication


Takashi Sakamoto
o-takashi@sakamocchi.jp




