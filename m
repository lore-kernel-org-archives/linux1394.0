Date: Mon, 10 Jan 2011 23:30:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: cdev: remove unneeded reference
Message-ID: <20110110233000.295a5858@stein>
In-Reply-To: <4D2B33CF.6070008@ladisch.de>
References: <4D2B333E.5040500@ladisch.de>
	<4D2B33CF.6070008@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 10 Clemens Ladisch wrote:
> For outbound transactions, the IDR's and the callback's references now
> have exactly the same lifetime, so we do not need both of them.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-cdev.c |    5 -----
>  1 file changed, 5 deletions(-)
> 
> --- a/drivers/firewire/core-cdev.c
> +++ b/drivers/firewire/core-cdev.c
> @@ -562,8 +562,6 @@ static void complete_transaction(struct
>  
>  	/* Drop the idr's reference */
>  	client_put(client);
> -	/* Drop the transaction callback's reference */
> -	client_put(client);
>  }
>  
>  static int init_request(struct client *client,
> @@ -601,9 +599,6 @@ static int init_request(struct client *c
>  	if (ret < 0)
>  		goto failed;
>  
> -	/* Get a reference for the transaction callback */
> -	client_get(client);
> -
>  	fw_send_request(client->device->card, &e->r.transaction,
>  			request->tcode, destination_id, request->generation,
>  			speed, request->offset, e->response.data,

Looks good to me.
-- 
Stefan Richter
-=====-==-== ---= -=-=-
http://arcgraph.de/sr/



