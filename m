Message-ID: <4C1120F8.3040909@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 19:29:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 07/16] firewire: core: add CSR SPLIT_TIMEOUT support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-8-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-8-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Implement the SPLIT_TIMEOUT registers.  Besides being required by the
> spec, this is desirable for some IIDC devices and necessary for many
> audio devices to be able to increase the timeout from userspace.

*Finally* something that is actually useful for something. :-)

[...]
> +static void update_split_timeout(struct fw_card *card)
> +{
> +	unsigned int cycles;
> +
> +	cycles = card->split_timeout_hi * 8000 + (card->split_timeout_lo >> 19);
> +
> +	cycles = max(cycles, 800u); /* minimum as per the spec */
> +	cycles = min(cycles, 3u * 8000u); /* maximum OHCI timeout */
> +
> +	card->split_timeout_cycles = cycles;
> +	card->split_timeout_jiffies = DIV_ROUND_UP(cycles * HZ, 8000);
> +}

Am I missing something in OHCI?  It looks to me as if OHCI supports the
same maximum as IEEE 1394 prescribes, i.e. 7 * 8000 + 7999 cycles.

Rest looks OK.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



