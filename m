Message-ID: <533D3310.30005@sakamocchi.jp>
Date: Thu, 03 Apr 2014 19:08:16 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH 05/44] firewire-lib: Add support for MIDI capture/playback
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-6-git-send-email-o-takashi@sakamocchi.jp>
	<533C6510.7000605@ladisch.de> <533D1CF4.1040302@sakamocchi.jp>
	<533D21DD.10400@ladisch.de>
In-Reply-To: <533D21DD.10400@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Adrian Knoth <adi@drcomp.erfurt.thur.de>, jan.svitok@gmail.com
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

(Apr 03 2014 17:54), Clemens Ladisch wrote:
> This is still wrong.  It should be:
>
> 		len = b[0] - 0x80;
> 		if (1 <= len && len <= 3 && s->midi[port])

Oops! Exactly.

I might be tired for this long developing...


Thank you

Takashi Sakamoto
o-takashi@sakamocchi.jp




