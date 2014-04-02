Message-ID: <533C6BE1.2050807@ladisch.de>
Date: Wed, 02 Apr 2014 21:58:25 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [FFADO-devel] [PATCH 05/44] firewire-lib: Add support
	for MIDI capture/playback
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-6-git-send-email-o-takashi@sakamocchi.jp>
	<533C6510.7000605@ladisch.de> <20140402194255.GZ12365@ltw.loris.tv>
In-Reply-To: <20140402194255.GZ12365@ltw.loris.tv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Adrian Knoth wrote:
> On Wed, Apr 02, 2014 at 09:29:20PM +0200, Clemens Ladisch wrote:
>
>>> +		len = b[0] - 0x80;
>>> +		if ((len > 1) &&  (3 < len) && (s->midi[port]))
>>
>> This condition is true only for len==2.
>
> I don't know if len can be larger than 3. If so, the condition requires
> len to be at least 4.

Oops, you're right.  (The goal is do detect 1..3.)


Regards,
Clemens



