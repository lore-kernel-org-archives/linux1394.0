Subject: Re: [PATCH 0/5 V2] Firewire networking assorted fixes
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <20101208040559.20639.qmail@stuge.se>
References: <1290996593-32416-1-git-send-email-maximlevitsky@gmail.com>
	<1291779177.32420.8.camel@maxim-laptop>
	<20101208040559.20639.qmail@stuge.se>
Date: Wed, 08 Dec 2010 13:58:05 +0200
Message-ID: <1291809485.5421.0.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Stuge <peter@stuge.se>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2010-12-08 at 05:05 +0100, Peter Stuge wrote:
> Maxim Levitsky wrote:
> > Today I have achieved the ultimate goal,
> > full support of firewire networking via NetworkManager.
> 
> :)
> 
> 
> > diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
> > index ac563d6..67bad9c 100644
> > --- a/drivers/firewire/net.c
> > +++ b/drivers/firewire/net.c
> ..
> > @@ -1553,6 +1564,7 @@ static void fwnet_remove_peer(struct fwnet_peer *peer)
> >  
> >  	spin_lock_irq(&peer->dev->lock);
> >  	list_del(&peer->peer_link);
> > +	peer->dev->peer_count--;
> >  	spin_unlock_irq(&peer->dev->lock);
> >  
> >  	list_for_each_entry_safe(pd, pd_next, &peer->pd_list, pd_link)
> > @@ -1575,6 +1587,11 @@ static int fwnet_remove(struct device *_dev)
> >  
> >  	fwnet_remove_peer(peer);
> >  
> > +	/* If we serve just one node, that means we lost link
> > +		with outer world */
> > +	if (dev->peer_count == 1)
> > +		netif_carrier_off(dev->netdev);
> 
> Since the check is after calling fwnet_remove_peer() shouldn't it
> check for == 0 instead? Or is the controller itself added as a peer
> too? (Maybe, since the carrier_on was under a > 1 condition.)
Yes controller, is a peer too.

Best regards,
	Maxim Levitsky

> 
> 
> //Peter
> 
> ------------------------------------------------------------------------------
> What happens now with your Lotus Notes apps - do you make another costly 
> upgrade, or settle for being marooned without product support? Time to move
> off Lotus Notes and onto the cloud with Force.com, apps are easier to build,
> use, and manage than apps on traditional platforms. Sign up for the Lotus 
> Notes Migration Kit to learn more. http://p.sf.net/sfu/salesforce-d2d
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel





