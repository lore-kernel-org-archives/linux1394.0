Message-ID: <4E833A39.5080907@ladisch.de>
Date: Wed, 28 Sep 2011 17:16:09 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Use posted writes for firewire-net.
References: <1317066270-2310-1-git-send-email-stephan@gatzka.org>
In-Reply-To: <1317066270-2310-1-git-send-email-stephan@gatzka.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
> -		fw_error("PCI posted write error\n");
> +		if (printk_ratelimit())
> +			fw_error("PCI posted write error\n");

Do you expect these to happen more often (more than for the posted
writes used by firewire-sbp2)?


Regards,
Clemens



