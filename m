Message-ID: <533C709F.3040109@ladisch.de>
Date: Wed, 02 Apr 2014 22:18:39 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 08/44] firewire-lib: Add support for channel
	mapping
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-9-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1395400229-22957-9-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net, perex@perex.cz

Takashi Sakamoto wrote:
> Some devices arrange the position of PCM/MIDI data channel in AMDTP packet.
> This commit allows drivers to set channel mapping.
>
> +++ b/sound/firewire/amdtp.h
>  /*
> + * This module supports maximum 64 PCM channels for one PCM stream
> + * This is for our convinience.

                      convenience


Regards,
Clemens



