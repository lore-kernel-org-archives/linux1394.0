Message-ID: <4C1132E9.9070906@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 20:46:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 10/16] firewire: add CSR BUSY_TIMEOUT support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-11-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-11-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Implement the BUSY_TIMEOUT register, which is required for nodes that
> support retries.
[...]
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -1731,7 +1731,8 @@ static int ohci_enable(struct fw_card *card,
>  	reg_write(ohci, OHCI1394_ATRetries,
>  		  OHCI1394_MAX_AT_REQ_RETRIES |
>  		  (OHCI1394_MAX_AT_RESP_RETRIES << 4) |
> -		  (OHCI1394_MAX_PHYS_RESP_RETRIES << 8));
> +		  (OHCI1394_MAX_PHYS_RESP_RETRIES << 8) |
> +		  (200 << 16));

The changelog misses to mention that fw-ohci always disabled dual phase
retry protocol before this patch, and now enables it on controllers that
support it.

Otherwise OK.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



