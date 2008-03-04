Message-ID: <47CDAD6C.1060206@s5r6.in-berlin.de>
Date: Tue, 04 Mar 2008 21:13:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2 should use device's Reconnect_Timeout
References: <200803041422.59490.jwilson@redhat.com>
In-Reply-To: <200803041422.59490.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Many SBP-2 targets provide a reconnect timeout entry in their
> config rom, and per section 8.3 of the SBP-2 specification, we
> should wait max_reconnect_hold + 1 seconds for reply to a reconnect
> management operation request block.

No, the meaning is a bit different.  max_reconnect_hold (in the config 
ROM, as per clause 7.4.9) merely says what the upper bound of 
reconnect_hold is.  reconnect_hold (in the login response, as per clause 
5.1.3.1) says how long a target will keep login credentials stored after 
a bus reset.

Clauses 5.1.3.1 and 8.3 effectively say that the only things accepted by 
the target during the time between bus reset and reconnect_hold timeout are
   - reconnect request from the previously logged in initiator,
   - nonexclusive login request from other initiators if supported and
     permitted by the previously logged in initiator.

IOW it's not that the requester of reconnect is required to wait 
reconnect_hold for reconnect status.  Not at all.  Instead, the 
requester should wait mgt_ORB_timeout * 500ms for reconnect status after 
sending a reconnect request.

So, reconnect_hold is a requirement for when to _send_ a reconnect 
request, and max_reconnect_hold is a fairly uninteresting upper bound of 
reconnect_hold.

More comments below...

> The most common value I've seen
> specified is 3 seconds, which means a 4 second timeout, vs. the
> current 2 second timeout for all non-login orbs. This change should
> increase the frequency with which reconnect attempts succeed, meaning
> we don't have to do the whole logout/login process as often when
> re-establishing connection to a device after a bus reset.
> 
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>
> ---
> 
>  drivers/firewire/fw-sbp2.c |   21 +++++++++++++++++++--
>  1 files changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
> index d6d62c6..6ae6998 100644
> --- a/drivers/firewire/fw-sbp2.c
> +++ b/drivers/firewire/fw-sbp2.c
> @@ -158,6 +158,7 @@ struct sbp2_target {
>  	int address_high;
>  	unsigned int workarounds;
>  	unsigned int mgt_orb_timeout;
> +	unsigned int max_reconnect_hold;
>  
>  	int dont_block;	/* counter for each logical unit */
>  	int blocked;	/* ditto */
> @@ -177,6 +178,7 @@ struct sbp2_target {
>  /* Unit directory keys */
>  #define SBP2_CSR_UNIT_CHARACTERISTICS	0x3a
>  #define SBP2_CSR_FIRMWARE_REVISION	0x3c
> +#define SBP2_CSR_RECONNECT_TIMEOUT	0x3d
>  #define SBP2_CSR_LOGICAL_UNIT_NUMBER	0x14
>  #define SBP2_CSR_LOGICAL_UNIT_DIRECTORY	0xd4
>  
> @@ -538,14 +540,24 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu, 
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

We could use max_reconnect_hold here to compute a clever suggestion for 
MANAGEMENT_ORB_RECONNECT(x).  But we don't really need to, because 
according to the spec and to tests with all of my SBP-2 devices, we can 
fill in arbitrarily high values in there, up to 0xf (32768 seconds).

reconnect_hold in the login response will be the minimum of what we 
asked for in the login request and what the bridge supports, regardless 
if we knew beforehand what the bridge supports.

>  		timeout = lu->tgt->mgt_orb_timeout;
> -	} else {
> +		break;
> +
> +	case SBP2_RECONNECT_REQUEST:
> +		/* Per section 8.3 of the SBP-2 spec. Convert to msecs. */
> +		timeout = (lu->tgt->max_reconnect_hold + 1) * 1000U;
> +		break;
> +
> +	default:
>  		timeout = SBP2_ORB_TIMEOUT;
> +		break;
>  	}

According to the spec, "timeout = lu->tgt->mgt_orb_timeout" would be the 
correct thing to do in all cases.

I suggest we indeed use mgt_orb_timeout in all cases --- after having 
implemented
   - either multithreaded login/ inquiry/ reconnect/ relogin,
   - or further split up login/ reconnect/ relogin jobs
in order to not delay work for other targets while waiting for status 
from a slow target.

This aside, did you see targets send reconnect status more than 2 
seconds ( = SBP2_ORB_TIMEOUT) after the driver sent the reconnect request?

>  
>  	init_completion(&orb->done);
> @@ -1000,6 +1012,11 @@ static int sbp2_scan_unit_dir(struct sbp2_target *tgt, 
> u32 *directory,
>  					  tgt->mgt_orb_timeout / 1000);
>  			break;
>  
> +		case SBP2_CSR_RECONNECT_TIMEOUT:
> +			/* SBP-2 spec, section 7.4.9, value in 1s units */
> +			tgt->max_reconnect_hold = (unsigned int) value;
> +			break;
> +
>  		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
>  			if (sbp2_add_logical_unit(tgt, value) < 0)
>  				return -ENOMEM;
> 

That's the only part of the patch which I agree with.  :-)
-- 
Stefan Richter
-=====-==--- --== --=--
http://arcgraph.de/sr/



