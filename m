Subject: Re: [PATCH libraw1394] Work without permission to access local
	node's /dev/fw*
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.ddb6bee5b2b53dff@s5r6.in-berlin.de>
References: <tkrat.ddb6bee5b2b53dff@s5r6.in-berlin.de>
Date: Sat, 10 Jan 2009 10:54:27 -0800
Message-Id: <1231613667.3538.23.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Sat, 2009-01-10 at 19:28 +0100, Stefan Richter wrote:
> @@ -161,14 +160,16 @@ scan_devices(fw_handle_t handle)
>  		if (err < 0)
>  			continue;
>  
> -		if (i < MAX_PORTS && reset.node_id == reset.local_node_id) {
> -			fname_str_sz = sizeof(ports[i].device_file) - 1;
> -			strncpy(ports[i].device_file, filename, fname_str_sz);
> -			ports[i].device_file[fname_str_sz] = '\0';
> -			ports[i].node_count = (reset.root_node_id & 0x3f) + 1;
> -			ports[i].card = get_info.card;
> -			i++;
> -		}
> +		for (j = 0; j < i; j++)
> +			if (ports[j].card == get_info.card)
> +				continue;
> +

That continue statement doesn't do what you intended I think.

-David




