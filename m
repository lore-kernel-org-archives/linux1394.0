Message-ID: <517D1B96.3070304@ladisch.de>
Date: Sun, 28 Apr 2013 14:52:38 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 1/4] Rename functions, structure and member
	name for AMDTP
References: <1367125334-446-1-git-send-email-o-takashi@sakamocchi.jp>
	<1367125334-446-2-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1367125334-446-2-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, perex@perex.cz

Takashi Sakamoto wrote:
> This patch rename some functions, structure and member name to reuse them
> in both AMDTP receive and AMDTP transmit stream.

> +++ b/sound/firewire/amdtp.c

> -int amdtp_out_stream_init(struct amdtp_out_stream *s, struct fw_unit *unit,
> -			  enum cip_out_flags flags)
> +int amdtp_stream_init(struct amdtp_stream *s, struct fw_unit *unit,
> +			  enum cip_flags flags)

Please adjust the indentation in such cases.


Regards,
Clemens



