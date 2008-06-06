Message-ID: <4849920D.5000505@s5r6.in-berlin.de>
Date: Fri, 06 Jun 2008 21:37:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
References: <20080605153131.GA24375@redhat.com>
	<48487D14.3090709@s5r6.in-berlin.de>
	<48488587.4000304@s5r6.in-berlin.de>
	<48497545.90408@s5r6.in-berlin.de>
In-Reply-To: <48497545.90408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, zaitcev@redhat.com

Stefan Richter wrote:
> Jay Fenlason wrote:
>> +        fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
>> + card->irm_node->node_id, a->generation, card->irm_node->max_speed,
>> + CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI, &a->lock_data[0], 8,
>> + broadcast_worker, a);
>> +        return;
> 
> irm_node->max_speed won't work with S100B...S400B or in the unlikely 
> case that the IRM's link speed is less than its PHY speed.
> 
> Speak to the fw_device in irm_node->data.
> 
> There are caveats in accessing nodes and their data.  You might need to 
> take card->lock, then fw_device_get() the fw_device, then drop the lock, 
> then _put the fw_device when done with it.

No, simpler:

	struct fw_device *tmp;

	/* protect against changes of card->irm_node */
	spin_lock_irqsave(&device->card->lock, flags);

	node_id = card->irm_node->node_id;
	tmp = card->irm_node->data;
	speed = tmp ? tmp->max_speed : SCODE_100;

	/* note, don't use tmp after leaving the locked section */
	spin_unlock_irqrestore(&device->card->lock, flags);

	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
			node_id, a->generation, speed,
			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
			&a->lock_data[0], 8, broadcast_worker, a);

Or simplest:

	struct fw_node *irm_node;

	irm_node = fw_node_get(card->irm_node);
	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
			irm_node->node_id, a->generation, SCODE_100,
			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
			&a->lock_data[0], 8, broadcast_worker, a);
	fw_node_put(irm_node);


A dereference like card->irm_node->node_id is unsafe outside card->lock 
protected sections.  (Hmm, fill_bus_reset_event is in trouble; one of 
its callers does not hold card->lock.)
-- 
Stefan Richter
-=====-==--- -==- --==-
http://arcgraph.de/sr/



