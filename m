Message-ID: <52936C44.7070606@ladisch.de>
Date: Mon, 25 Nov 2013 16:27:00 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 02/17] firewire-lib: Add macros instead of
	fixed value for AMDTP
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
	<1385186884-8259-3-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1385186884-8259-3-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> This patch adds some macros instead of fixed value for AMDTP in IEC 61883-6.
> These macros will also be used by followed patches.

> +++ b/sound/firewire/amdtp.c

> +/*
> + * Audio and Music transfer protocol specific parameters
> + * only "Clock-based rate controll mode" is supported
                             ^^^^^^^^
                             control

> -		return 0xffff; /* no info */
> +		return CIP_SYT_NO_INFO; /* no info */

The comment is now superfluous.


Regards,
Clemens



