Message-ID: <20101208040559.20639.qmail@stuge.se>
Date: Wed, 8 Dec 2010 05:05:59 +0100
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH 0/5 V2] Firewire networking assorted fixes
References: <1290996593-32416-1-git-send-email-maximlevitsky@gmail.com>
	<1291779177.32420.8.camel@maxim-laptop>
MIME-Version: 1.0
In-Reply-To: <1291779177.32420.8.camel@maxim-laptop>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Maxim Levitsky wrote:
> Today I have achieved the ultimate goal,
> full support of firewire networking via NetworkManager.

:)


> diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
> index ac563d6..67bad9c 100644
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
..
> @@ -1553,6 +1564,7 @@ static void fwnet_remove_peer(struct fwnet_peer *peer)
>  
>  	spin_lock_irq(&peer->dev->lock);
>  	list_del(&peer->peer_link);
> +	peer->dev->peer_count--;
>  	spin_unlock_irq(&peer->dev->lock);
>  
>  	list_for_each_entry_safe(pd, pd_next, &peer->pd_list, pd_link)
> @@ -1575,6 +1587,11 @@ static int fwnet_remove(struct device *_dev)
>  
>  	fwnet_remove_peer(peer);
>  
> +	/* If we serve just one node, that means we lost link
> +		with outer world */
> +	if (dev->peer_count == 1)
> +		netif_carrier_off(dev->netdev);

Since the check is after calling fwnet_remove_peer() shouldn't it
check for == 0 instead? Or is the controller itself added as a peer
too? (Maybe, since the carrier_on was under a > 1 condition.)


//Peter



