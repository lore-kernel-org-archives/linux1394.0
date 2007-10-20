Message-ID: <471A7522.4010007@s5r6.in-berlin.de>
Date: Sat, 20 Oct 2007 23:37:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: don't let non-irm-capable nodes contend for
	bus-master.
References: <20071009223532.31229.26988.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071009223532.31229.26988.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
>  drivers/firewire/fw-card.c        |    6 ++++--
>  drivers/firewire/fw-cdev.c        |    3 ++-
>  drivers/firewire/fw-device.c      |    6 ++++--
>  drivers/firewire/fw-topology.c    |   10 ++++++++--
>  drivers/firewire/fw-transaction.h |    2 ++
>  5 files changed, 20 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/firewire/fw-card.c b/drivers/firewire/fw-card.c
> index 3e97199..9bfc38f 100644
> --- a/drivers/firewire/fw-card.c
> +++ b/drivers/firewire/fw-card.c
> @@ -294,7 +294,8 @@ fw_card_bm_work(struct work_struct *work)
>  		 * this task 100ms from now.
>  		 */
>  		spin_unlock_irqrestore(&card->lock, flags);
> -		schedule_delayed_work(&card->work, DIV_ROUND_UP(HZ, 10));
> +		if (card->is_irm_contender)
> +			schedule_delayed_work(&card->work, DIV_ROUND_UP(HZ, 10));
>  		return;
>  	}
>  

This hunk is not necessary, because fw_card_bm_work should not be
executed anyway if the local node isn't contender.

> @@ -395,7 +396,8 @@ fw_card_initialize(struct fw_card *card, const struct fw_card_driver *driver,
>  
>  	card->local_node = NULL;
>  
> -	INIT_DELAYED_WORK(&card->work, fw_card_bm_work);
> +	if (card->is_irm_contender)
> +		INIT_DELAYED_WORK(&card->work, fw_card_bm_work);
>  }
>  EXPORT_SYMBOL(fw_card_initialize);
>  

This hunk is wrong.  When fw_card_initialize is called, the selfIds
haven't been received yet, but you take the is_irm_contender information
from the selfIDs.

> diff --git a/drivers/firewire/fw-cdev.c b/drivers/firewire/fw-cdev.c
> index 659d27d..95bc479 100644
> --- a/drivers/firewire/fw-cdev.c
> +++ b/drivers/firewire/fw-cdev.c
> @@ -210,7 +210,8 @@ fill_bus_reset_event(struct fw_cdev_event_bus_reset *event,
>  	event->node_id       = client->device->node_id;
>  	event->local_node_id = card->local_node->node_id;
>  	event->bm_node_id    = 0; /* FIXME: We don't track the BM. */
> -	event->irm_node_id   = card->irm_node->node_id;
> +        event->irm_node_id = card->irm_node ?
> +		card->irm_node->node_id : LOCAL_BUS | 63;
>  	event->root_node_id  = card->root_node->node_id;
>  	event->generation    = card->generation;
>  }

Here is a whitespace issue.  (But I would adjust minor things like this
before commit anyway.)

> diff --git a/drivers/firewire/fw-device.c b/drivers/firewire/fw-device.c
> index 2b65863..0046e75 100644
> --- a/drivers/firewire/fw-device.c
> +++ b/drivers/firewire/fw-device.c
> @@ -662,7 +662,8 @@ static void fw_device_init(struct work_struct *work)
>  		} else {
>  			fw_notify("giving up on config rom for node id %x\n",
>  				  device->node_id);
> -			if (device->node == device->card->root_node)
> +			if (device->node == device->card->root_node &&
> +			    device->card->is_irm_contender)
>  				schedule_delayed_work(&device->card->work, 0);
>  			fw_device_release(&device->device);
>  		}
> @@ -719,7 +720,8 @@ static void fw_device_init(struct work_struct *work)
>  	 * just end up running the IRM work a couple of extra times -
>  	 * pretty harmless.
>  	 */
> -	if (device->node == device->card->root_node)
> +	if (device->node == device->card->root_node &&
> +	    device->card->is_irm_contender)
>  		schedule_delayed_work(&device->card->work, 0);
>  
>  	return;
> diff --git a/drivers/firewire/fw-topology.c b/drivers/firewire/fw-topology.c
> index 54b93cb..ce0320d 100644
> --- a/drivers/firewire/fw-topology.c
> +++ b/drivers/firewire/fw-topology.c
> @@ -223,8 +223,13 @@ static struct fw_node *build_tree(struct fw_card *card,
>  			return NULL;
>  		}
>  
> -		if (phy_id == (card->node_id & 0x3f))
> +		if (phy_id == (card->node_id & 0x3f)) {
>  			local_node = node;
> +			if (SELF_ID_CONTENDER(q)) {
> +				fw_notify("* node %x is contender\n", card->node_id);
> +				card->is_irm_contender = 1;
> +			}
> +		}
>  
>  		if (SELF_ID_CONTENDER(q))
>  			irm_node = node;
> @@ -516,7 +521,8 @@ fw_core_handle_bus_reset(struct fw_card *card,
>  	card->node_id = node_id;
>  	card->generation = generation;
>  	card->reset_jiffies = jiffies;
> -	schedule_delayed_work(&card->work, 0);
> +	if (card->is_irm_contender)
> +		schedule_delayed_work(&card->work, 0);
>  
>  	local_node = build_tree(card, self_ids, self_id_count);
>  

Hmm.  This is quite a repetition of

	if (card->is_irm_contender)
		schedule_delayed_work(&card->work, dealay);

and as mentioned it is unnecessary for current mainline.  Couldn't you
simply define a dummy workqueue function in fw-vhci.c and override
fw-core's workqueue choice by

		fw_card_initialize(&vhci_bus.devs[i].card, &vhci_driver,
				   &vhci_bus_dev);
		INIT_DELAYED_WORK(&vhci_bus.devs[i].card.work,
				  fw_vhci_card_dummy_work);

in fw_vhci_init?  This occurs as an appropriate solution to me as long
as vhci (without IRM capability) isn't in mainline.  (If it goes
mainline, it should either have IRM capability or more care needs to be
taken regarding the local node's bus info block and perhaps its CSRs.)

> diff --git a/drivers/firewire/fw-transaction.h b/drivers/firewire/fw-transaction.h
> index fa7967b..67d2838 100644
> --- a/drivers/firewire/fw-transaction.h
> +++ b/drivers/firewire/fw-transaction.h
> @@ -259,6 +259,8 @@ struct fw_card {
>  	struct delayed_work work;
>  	int bm_retries;
>  	int bm_generation;
> +
> +	u8 is_irm_contender : 1;
>  };
>  
>  struct fw_card *fw_card_get(struct fw_card *card);

As it stands, this doesn't save space (and doesn't have to) and
therefore could better be written as

	bool is_irm_contender;

But it's unnecessary anyway if you go for the dummy workqueue job solution.

The issue with the bus info block and potential issues with CSRs aside,
if you go the dummy workqueue function route, then the only hunk which
you still need to patch in into fw-core to avoid NULL pointer references
is the one in fill_bus_reset_event.  You could easily maintain this
small patch out-of-tree as long as fw-vhci remains out-of-tree.

Or did I miss something?
-- 
Stefan Richter
-=====-=-=== =-=- =-=--
http://arcgraph.de/sr/

