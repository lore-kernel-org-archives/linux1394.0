Date: Sat, 21 Jun 2008 15:43:41 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libraw1394 patch]  Fix raw1394_read_cycle_timer after juju
	integration
In-Reply-To: <tkrat.bef510e320235a97@s5r6.in-berlin.de>
Message-ID: <tkrat.2c6cf3bbd0cf6a0f@s5r6.in-berlin.de>
References: <tkrat.bef510e320235a97@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> --- a/src/dispatch.c
> +++ b/src/dispatch.c
> @@ -543,3 +543,14 @@ void raw1394_iso_shutdown(raw1394handle_t handle)
>  	else
>  		ieee1394_iso_shutdown(handle->mode.ieee1394);
>  }
> +
> +int raw1394_read_cycle_timer(raw1394handle_t handle,
> +                             u_int32_t *cycle_timer, u_int64_t *local_time)
> +{
> +	if (handle && handle->is_fw)
> +		return fw_read_cycle_timer(handle->mode.fw,
> +			cycle_timer, local_time);
> +	else
> +		return ieee1394_read_cycle_timer(handle->mode.ieee1394,
> +			cycle_timer, local_time);
> +}

Hmm, why do we check for handle != NULL at all when it will crash in the
else branch anyway?  (I blindly copied this from other functions in
dispatch.c.)
-- 
Stefan Richter
-=====-==--- -==- =-=-=
http://arcgraph.de/sr/




