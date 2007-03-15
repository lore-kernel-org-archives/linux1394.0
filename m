Message-ID: <45F9831C.1080103@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 18:32:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/6] Move sync and tag parameters to start_iso ioctl.
References: <11739080981462-git-send-email-krh@redhat.com>
	<1173908104316-git-send-email-krh@redhat.com>
In-Reply-To: <1173908104316-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> @@ -678,7 +669,16 @@ static int ioctl_start_iso(struct client *client, void __user *arg)
>  	if (copy_from_user(&request, arg, sizeof request))
>  		return -EFAULT;
>  
> -	return fw_iso_context_start(client->iso_context, request.cycle);
> +	if (client->iso_context->type == FW_ISO_CONTEXT_RECEIVE) {
> +		if (request.tags == 0 || request.tags > 15)
> +			return -EINVAL;
> +		
   ^^^^^^^^^^^^^
I stripped the trailing tabs, then committed to git. Committed all other
of the 6 patches too but like to hear your conclusion on the sd
refcounting thing. :-)
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



