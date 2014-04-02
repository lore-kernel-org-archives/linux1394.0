Message-ID: <533C6510.7000605@ladisch.de>
Date: Wed, 02 Apr 2014 21:29:20 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 05/44] firewire-lib: Add support for MIDI
	capture/playback
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-6-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1395400229-22957-6-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net, perex@perex.cz

Takashi Sakamoto wrote:
> For capturing/playbacking MIDI messages, this commit adds one MIDI conformant
> data channel.
>
> +++ b/sound/firewire/amdtp.c
> +static void amdtp_pull_midi(struct amdtp_stream *s,
> +			    __be32 *buffer, unsigned int frames)
> +{
> +	unsigned int f, port;
> +	int len;
> +	u8 *b;
> +
> +	for (f = 0; f < frames; f++) {
> +		port = (s->data_block_counter + f) % 8;
> +		b = (u8 *)&buffer[s->pcm_channels + 1];
>
> +		len = b[0] - 0x80;
> +		if ((len > 1) &&  (3 < len) && (s->midi[port]))

This condition is true only for len==2.

> +			snd_rawmidi_receive(s->midi[port], b + 1, len);
> +
> +		buffer += s->data_block_quadlets;
> +	}
>  }


Regards,
Clemens



