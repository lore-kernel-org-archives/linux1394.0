Subject: Re: [PATCH 1/2] sbp-target: use simple assignment in
	tgt_agent_rw_agent_state()
From: "Nicholas A. Bellinger" <nab@linux-iscsi.org>
In-Reply-To: <1355263128-117485-2-git-send-email-bootc@bootc.net>
References: <1355263128-117485-1-git-send-email-bootc@bootc.net>
	<1355263128-117485-2-git-send-email-bootc@bootc.net>
Date: Tue, 11 Dec 2012 15:11:03 -0800
Message-ID: <1355267463.7728.4.camel@haakon2.linux-iscsi.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, target-devel <target-devel@vger.kernel.org>, Clemens, Andy Grover <agrover@redhat.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>

Hi Chris,

On Tue, 2012-12-11 at 21:58 +0000, Chris Boot wrote:
> There is no need to memcpy() a 32-bit integer. The data pointer is
> guaranteed to be quadlet aligned by the FireWire stack so we can replace
> the memcpy() with an assignment.
> 
> Thanks to Stefan Richter.
> 

Looks good to me.  Applying to for-next now to be included in the v3.8
PULL request.

Thanks!

--nab

> Signed-off-by: Chris Boot <bootc@bootc.net>
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Cc: Andy Grover <agrover@redhat.com>
> Cc: Clemens Ladisch <clemens@ladisch.de>
> Cc: Nicholas A. Bellinger <nab@linux-iscsi.org>
> ---
>  drivers/target/sbp/sbp_target.c |    7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/target/sbp/sbp_target.c b/drivers/target/sbp/sbp_target.c
> index 0d6d7c1..f0a2a1d 100644
> --- a/drivers/target/sbp/sbp_target.c
> +++ b/drivers/target/sbp/sbp_target.c
> @@ -704,16 +704,17 @@ static void session_maintenance_work(struct work_struct *work)
>  static int tgt_agent_rw_agent_state(struct fw_card *card, int tcode, void *data,
>  		struct sbp_target_agent *agent)
>  {
> -	__be32 state;
> +	int state;
>  
>  	switch (tcode) {
>  	case TCODE_READ_QUADLET_REQUEST:
>  		pr_debug("tgt_agent AGENT_STATE READ\n");
>  
>  		spin_lock_bh(&agent->lock);
> -		state = cpu_to_be32(agent->state);
> +		state = agent->state;
>  		spin_unlock_bh(&agent->lock);
> -		memcpy(data, &state, sizeof(state));
> +
> +		*(__be32 *)data = cpu_to_be32(state);
>  
>  		return RCODE_COMPLETE;
>  





