Message-ID: <51AC7BA4.4020804@ladisch.de>
Date: Mon, 03 Jun 2013 13:19:00 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 8/8] modify Makefile and Kconfig to build this module
References: <1370102158-24389-1-git-send-email-o-takashi@sakamocchi.jp>
	<1370102158-24389-9-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1370102158-24389-9-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: o-takashi@sakamocchi.jp
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net, perex@perex.cz

o-takashi@sakamocchi.jp wrote:
> +config SND_FIREWORKS
> +	tristate "Echo Fireworks chipset support"
> +	select SND_PCM
> +	select SND_RAWMIDI
> +	select SND_FIREWIRE_LIB
> +	help
> +	  Say Y here to include support for FireWire devices based
> +	  on Echo Digital Audio's Fireworks architecture:
> +	  * Echo AudioFire 2/4/8/8a/Pre8/12
> +	  * Echo Fireworks 8/HDMI
> +	  * Gibson Goldtop/RIP
> +	  * Mackie Onyx 400F/1200F
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called snd-fireworks.

We'll have to find some mechanism to prevent FFADO from blowing up just
because a distribution update has introduced this driver.


Regards,
Clemens



