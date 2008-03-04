Message-ID: <47CDBD2E.9090801@s5r6.in-berlin.de>
Date: Tue, 04 Mar 2008 22:20:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2 should use device's Reconnect_Timeout
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>
	<200803041609.02148.jwilson@redhat.com>
In-Reply-To: <200803041609.02148.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> +#define SBP2_MAX_RECONNECT_ORB_TIMEOUT	6000U	/* Timeout in ms */
>  #define SBP2_ORB_TIMEOUT		2000U	/* Timeout in ms */
>  #define SBP2_ORB_NULL			0x80000000
>  #define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
> @@ -538,14 +539,24 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu, 
> int node_id,
>  	orb->request.status_fifo.low  =
>  		cpu_to_be32(lu->address_handler.offset);
>  
> -	if (function == SBP2_LOGIN_REQUEST) {
> +	switch (function) {
> +
> +	case SBP2_LOGIN_REQUEST:
>  		/* Ask for 2^2 == 4 seconds reconnect grace period */
>  		orb->request.misc |= cpu_to_be32(
>  			MANAGEMENT_ORB_RECONNECT(2) |
>  			MANAGEMENT_ORB_EXCLUSIVE(sbp2_param_exclusive_login));
>  		timeout = lu->tgt->mgt_orb_timeout;
> -	} else {
> +		break;
> +
> +	case SBP2_RECONNECT_REQUEST:
> +		timeout = min(SBP2_MAX_RECONNECT_ORB_TIMEOUT,
> +			      lu->tgt->mgt_orb_timeout);

OK, I will test this with a few combinations of multiple targets on the 
same bus to see if the increased timeout isn't detrimental to those setups.
-- 
Stefan Richter
-=====-==--- --== --=--
http://arcgraph.de/sr/



