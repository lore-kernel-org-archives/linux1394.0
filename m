Message-ID: <52936C78.1050204@ladisch.de>
Date: Mon, 25 Nov 2013 16:27:52 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 07/17] firewire-lib: give syt value to
	handle_out_packet()
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
	<1385186884-8259-8-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1385186884-8259-8-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> For duplex streams with synchronization, this driver should pass 'presentation
> timestamp' from transmit packets to out packets. This commit is preparation for
> this.

> +	for (i = 0; i < packets; ++i) {
> +		syt = calculate_syt(s, ++cycle);
>  		handle_out_packet(s, ++cycle);
> +	}

The syt is thrown away, and cycle is incremented twice.


... I'll review the other patches later.


Regards,
Clemens



