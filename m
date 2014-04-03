Message-ID: <533DC15B.8030103@ladisch.de>
Date: Thu, 03 Apr 2014 22:15:23 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 17/44] fireworks: Add transaction and some
	commands
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-18-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1395400229-22957-18-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Takashi Sakamoto wrote:
> +#define MEMORY_SPACE_EFW_RESPONSE	0xecc080000000
> +/* this is for juju convinience? */
> +#define MEMORY_SPACE_EFW_END		0xecc080000200

A single write transaction cannot be larger than 0x200 bytes.


Regards,
Clemens



