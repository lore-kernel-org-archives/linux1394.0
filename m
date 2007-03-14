Message-ID: <45F87D08.6030400@s5r6.in-berlin.de>
Date: Wed, 14 Mar 2007 23:54:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 6/6] Add ref-counting for sbp2_device and hold a ref while
	we have work scheduled.
References: <11739080981462-git-send-email-krh@redhat.com>
	<1173908104316-git-send-email-krh@redhat.com>
	<11739081041564-git-send-email-krh@redhat.com>
	<11739081051218-git-send-email-krh@redhat.com>
	<11739081052510-git-send-email-krh@redhat.com>
	<117390810625-git-send-email-krh@redhat.com>
In-Reply-To: <117390810625-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> @@ -650,10 +670,14 @@ static int sbp2_probe(struct device *dev)
>  			  unit->device.bus_id,
>  			  sd->workarounds, firmware_revision, model);
>  
> +	get_device(&unit->device);
> +
>  	/* We schedule work to do the login so we can easily
> -	 * reschedule retries. */
> +	 * reschedule retries. Always get the ref before scheduling
> +	 * work.*/
>  	INIT_DELAYED_WORK(&sd->work, sbp2_login);
> -	schedule_delayed_work(&sd->work, 0);
> +	if (schedule_delayed_work(&sd->work, 0))
> +		kref_get(&sd->kref);
>  
>  	return 0;
>  }

Better do it like the comment says.

	kref_get(&sd->kref);
	if (!schedule_delayed_work(&sd->work, 0))
		kref_put(&sd->kref, release_sbp2_device);

I can send a follow-up patch if you agree on this.

> @@ -719,7 +736,8 @@ static void sbp2_update(struct fw_unit *unit)
>  
>  	sd->retries = 0;
>  	fw_device_enable_phys_dma(device);
> -	schedule_delayed_work(&sd->work, 0);
> +	if (schedule_delayed_work(&sd->work, 0))
> +		kref_get(&sd->kref);
>  }
>  
>  #define SBP2_UNIT_SPEC_ID_ENTRY	0x0000609e

Here too.
-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/



