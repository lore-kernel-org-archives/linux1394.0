Message-ID: <51AC7B79.5050007@ladisch.de>
Date: Mon, 03 Jun 2013 13:18:17 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/8] add main file of driver module
References: <1370102158-24389-1-git-send-email-o-takashi@sakamocchi.jp>
	<1370102158-24389-2-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1370102158-24389-2-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: o-takashi@sakamocchi.jp
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net, perex@perex.cz

o-takashi@sakamocchi.jp wrote:
> +#define VENDOR_ECHO_DIGITAL_AUDIO	0x001486
> +#define  MODEL_ECHO_AUDIOFIRE_2		0x000af2
> +#define  MODEL_ECHO_AUDIOFIRE_4		0x000af4
> +#define  MODEL_ECHO_AUDIOFIRE_8		0x000af8
> +/* #define  MODEL_ECHO_AUDIOFIRE_8A	0x?????? */
> +/* #define  MODEL_ECHO_AUDIOFIRE_PRE8	0x?????? */

The 8a has ID 0x000af9; please also add the Pre8 ID.


Regards,
Clemens



