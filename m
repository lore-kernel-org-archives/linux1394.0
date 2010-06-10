Message-ID: <4C114F7D.50303@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 22:47:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 15/16] firewire: allocate broadcast channel in hardware
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-16-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-16-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> On OHCI 1.1 controllers, let the hardware allocate the broadcast channel
> automatically.  This removes a theoretical race condition directly after
> a bus reset where it could be possible to read the channel allocation
> register with channel 31 still being unallocated.

Question is on which OHCI 1.1. chips this actually works. :-)

[...]
> @@ -543,7 +543,8 @@ void fw_core_handle_bus_reset(struct fw_card *card, int node_id, int generation,
>  
>  	spin_lock_irqsave(&card->lock, flags);
>  
> -	card->broadcast_channel_allocated = false;
> +	card->broadcast_channel_allocated = (card->driver->get_features(card) &
> +					     FEATURE_CHANNEL_31_ALLOCATED) != 0;
>  	card->node_id = node_id;
>  	/*
>  	 * Update node_id before generation to prevent anybody from using

The card->driver->get_features hook again.

card->broadcast_channel_allocated could be changed to an enum {
BC_NOT_ALLOCATED, BC_ALLOCATED, BC_AUTO_ALLOCATED, }; and the driver
could initialize it to version >= OHCI_VERSION_1_1 ? BC_AUTO_ALLOCATED :
BC_NOT_ALLOCATED.

fw_core_handle_bus_reset and allocate_broadcast_channel then do their
things but keep an eye on broadcast_channel_allocated possibly being
auto-allocated.

Hmm.  Maybe I take this patch as well as 11/16 "firewire: add CSR
PRIORITY_BUDGET support" which added the get_features hook and kill the
hook myself.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



