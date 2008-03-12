From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-sbp2: endianess annotation
Date: Wed, 12 Mar 2008 00:41:36 -0400
References: <200803060015.40357.jwilson@redhat.com>
	<47D1B761.4070207@s5r6.in-berlin.de>
	<tkrat.34e005b4d5bfe63b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.34e005b4d5bfe63b@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803120041.36109.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 11 March 2008 05:10:16 pm Stefan Richter wrote:
> Should be folded into "firewire: fw-sbp2: set single-phase retry_limit"
> before commit to for-linus.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
>
> diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
> index 366981b..fa3be7f 100644
> --- a/drivers/firewire/fw-sbp2.c
> +++ b/drivers/firewire/fw-sbp2.c
> @@ -831,7 +831,7 @@ static void sbp2_set_busy_timeout(struct
> sbp2_logical_unit *lu) struct fw_device *device =
> fw_device(lu->tgt->unit->device.parent); DECLARE_COMPLETION_ONSTACK(done);
>  	struct fw_transaction t;
> -	static u32 busy_timeout;
> +	static __be32 busy_timeout;
>
>  	busy_timeout = cpu_to_be32(SBP2_CYCLE_LIMIT | SBP2_RETRY_LIMIT);

Whoops, yeah, shoulda done that in the first place.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



