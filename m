Message-ID: <5294DF48.6000804@ladisch.de>
Date: Tue, 26 Nov 2013 18:50:00 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 06/17] firewire-lib: Add support for MIDI
	capture/playback
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
	<1385186884-8259-7-git-send-email-o-takashi@sakamocchi.jp>
	<52936C6F.1030200@ladisch.de> <52948E38.4090601@sakamocchi.jp>
	<52949BD5.6010601@ladisch.de> <5294D616.9020000@sakamocchi.jp>
In-Reply-To: <5294D616.9020000@sakamocchi.jp>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, perex@perex.cz

Takashi Sakamoto wrote:
> (Nov 26 2013 22:02), Clemens Ladisch wrote:
>> Takashi Sakamoto wrote:
>>> /*
>>>   * This module supports maximum 2 MIDI comformant data channels.
>>
>> Are there devices that use more than one?
>
> I know nothing. As long as I know, in BeBoB and Fireworks models, maximum number of 'MIDI comformant data channel' is 1 and 'maximum number of MPX-MIDI data channel' is 2.
>
> Should I limit the number of MIDI comformant data channel by 1?

If it makes the code simpler.


Regards,
Clemens



