Message-ID: <51AF4D6F.1030406@ladisch.de>
Date: Wed, 05 Jun 2013 16:38:39 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 2/2] Add MIDI stream support with data rate
	restriction
References: <1370100337-22463-1-git-send-email-o-takashi@sakamocchi.jp>
	<1370100337-22463-3-git-send-email-o-takashi@sakamocchi.jp>
	<51AC51D7.1040806@ladisch.de> <51AF24A7.9010005@sakamocchi.jp>
In-Reply-To: <51AF24A7.9010005@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
>> This comment might be misleading.  There is no such "negotiation
>> procedure"; RP27 mentions this only to allow for future extension.
>
> Here I can't find such a specification that define this "negotiation
> procedure".

No such procedure has ever been designed.
(Probably the bandwidth is large enough anyway.)

>> snd_rawmidi_receive() already reports errors; you can just ignore its
>> return value.
>
> I understand you mean "ALSA core prints debug message if
> snd_rawmidi_receive() failed so you don't need to check return value."

Yes.


Regards,
Clemens



