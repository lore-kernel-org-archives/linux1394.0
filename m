Message-ID: <4642D5F0.4090406@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 10:21:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/9] Allocate scsi_host up front and allocate the
	sbp2_device as hostdata.
References: <11787529952207-git-send-email-krh@redhat.com>
In-Reply-To: <11787529952207-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
>  static void
>  release_sbp2_device(struct kref *kref)
>  {
>  	struct sbp2_device *sd = container_of(kref, struct sbp2_device, kref);
> +	struct Scsi_Host *host =
> +		container_of((void *)sd, struct Scsi_Host, hostdata[0]);
>  
>  	sbp2_send_management_orb(sd->unit, sd->node_id, sd->generation,
>  				 SBP2_LOGOUT_REQUEST, sd->login_id, NULL);
>  
> -	remove_scsi_devices(sd->unit);
> -
> +	scsi_remove_host(host);
>  	fw_core_remove_address_handler(&sd->address_handler);
>  	fw_notify("removed sbp2 unit %s\n", sd->unit->device.bus_id);
>  	put_device(&sd->unit->device);
> -	kfree(sd);
> +	scsi_host_put(host);
>  }

Something which was already wrong before this patch:  First the
scsi_device has to be unregistered = shut down (after this patch this is
implicitly done in scsi_remove_host), and then fw-sbp2 can log out.  The
reason is that the SCSI stack's high-level will issue some last commands
during device shutdown.

Strange that I didn't notice it before.  Most of the time it doesn't
matter though because release_sbp2_device is usually called after
physical hot-unplug.

I (or you) can fix this sometime next week or so.  In case Linus picks
up Juju these days, the fix can go into an -rc.
-- 
Stefan Richter
-=====-=-=== -=-= -=-=-
http://arcgraph.de/sr/



