Date: Mon, 10 Jan 2011 23:14:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] firewire: cdev: remove unneeded idr_find() from
	complete_transaction()
Message-ID: <20110110231445.7543e8eb@stein>
In-Reply-To: <4D2B33AB.1010201@ladisch.de>
References: <4D2B333E.5040500@ladisch.de>
	<4D2B33AB.1010201@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 10 Clemens Ladisch wrote:
> Outbound transactions are never aborted with release_client_resource(),
> so it is not necessary for complete_transaction() to check whether the
> resource is still registered.  Only shutdown_resource() can abort such
> an transaction, and this is already handled with the in_shutdown check.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-cdev.c |    8 +-------
>  1 file changed, 1 insertion(+), 7 deletions(-)
> 
> --- a/drivers/firewire/core-cdev.c
> +++ b/drivers/firewire/core-cdev.c
> @@ -544,14 +544,8 @@ static void complete_transaction(struct
>  	 * 1. If called while in shutdown, the idr tree must be left untouched.
>  	 *    The idr handle will be removed and the client reference will be
>  	 *    dropped later.
> -	 * 2. If the call chain was release_client_resource ->
> -	 *    release_transaction -> complete_transaction (instead of a normal
> -	 *    conclusion of the transaction), i.e. if this resource was already
> -	 *    unregistered from the idr, the client reference will be dropped
> -	 *    by release_client_resource and we must not drop it here.
>  	 */
> -	if (!client->in_shutdown &&
> -	    idr_find(&client->resource_idr, e->r.resource.handle)) {
> +	if (!client->in_shutdown) {
>  		idr_remove(&client->resource_idr, e->r.resource.handle);
>  		/* Drop the idr's reference */
>  		client_put(client);

Looks good to me.
-- 
Stefan Richter
-=====-==-== ---= -=-=-
http://arcgraph.de/sr/



