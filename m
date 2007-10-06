Message-ID: <47080EE3.1060902@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 00:40:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/7] firewire: log errors to give some clues to users
	and devs	when on various failures.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202336.29219.86486.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006202336.29219.86486.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> --- a/drivers/firewire/fw-device.c
> +++ b/drivers/firewire/fw-device.c
> @@ -421,8 +421,10 @@ static int read_bus_info_block(struct fw_device *device)
>  
>  	/* First read the bus info block. */
>  	for (i = 0; i < 5; i++) {
> -		if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE)
> +		if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE) {
> +			fw_error ("error reading bus info block, ignoring device.\n");
>  			return -1;
> +		}
>  		/*
>  		 * As per IEEE1212 7.2, during power-up, devices can
>  		 * reply with a 0 for the first quadlet of the config

This is unnecessary.  The caller will log a message after the last
unsuccessful retry.

> @@ -431,8 +433,10 @@ static int read_bus_info_block(struct fw_device *device)
>  		 * harddisk).  In that case we just fail, and the
>  		 * retry mechanism will try again later.
>  		 */
> -		if (i == 0 && rom[i] == 0)
> +		if (i == 0 && rom[i] == 0) {
> +			fw_notify ("ignoring device not booted.\n");
>  			return -1;
> +		}
>  	}
>  
>  	device->max_speed = device->node->max_speed;

Ditto.

> @@ -481,26 +485,32 @@ static int read_bus_info_block(struct fw_device *device)
>  		 */
>  		key = stack[--sp];
>  		i = key & 0xffffff;
> -		if (i >= ARRAY_SIZE(rom))
> +		if (i >= ARRAY_SIZE(rom)) {
>  			/*
>  			 * The reference points outside the standard
>  			 * config rom area, something's fishy.
>  			 */
> +			fw_error ("invalid reference in config rom, ignoring device.\n");
>  			return -1;
> +		}

Could be something shorter like "invalid config rom offset\n", and the
comment could then be removed.

>  
>  		/* Read header quadlet for the block to get the length. */
> -		if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE)
> +		if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE) {
> +			fw_error ("error reading header @0x%08x in config rom, ignoring device.\n", i);
>  			return -1;
> +		}

Unnecessary again.

>  		end = i + (rom[i] >> 16) + 1;
>  		i++;
> -		if (end > ARRAY_SIZE(rom))
> +		if (end > ARRAY_SIZE(rom)) {
>  			/*
>  			 * This block extends outside standard config
>  			 * area (and the array we're reading it
>  			 * into).  That's broken, so ignore this
>  			 * device.
>  			 */
> +			fw_error ("invalid block-size in config rom, ignoring device.\n");
>  			return -1;
> +		}

As with the other bounds check.

>  
>  		/*
>  		 * Now read in the block.  If this is a directory
> @@ -508,8 +518,10 @@ static int read_bus_info_block(struct fw_device *device)
>  		 * it references another block, and push it in that case.
>  		 */
>  		while (i < end) {
> -			if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE)
> +			if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE) {
> +				fw_error ("error reading block @0x%08x from rom, ignoring device.\n", i);
>  				return -1;
> +			}
>  			if ((key >> 30) == 3 && (rom[i] >> 30) > 1 &&
>  			    sp < ARRAY_SIZE(stack))
>  				stack[sp++] = i + rom[i];

Unnecessary.

> @@ -520,8 +532,10 @@ static int read_bus_info_block(struct fw_device *device)
>  	}
>  
>  	device->config_rom = kmalloc(length * 4, GFP_KERNEL);
> -	if (device->config_rom == NULL)
> +	if (device->config_rom == NULL) {
> +		fw_error ("could not allocate memory for config rom, ignoring device.\n");
>  		return -1;
> +	}
>  	memcpy(device->config_rom, rom, length * 4);
>  	device->config_rom_length = length;
>  

Unnecessary, because a GFP_KERNEL allocation failure is very unlikely
and the driver will retry as if it was a read transaction failure.  If
this allocation fails even in all retries, there will be a slightly
misleading message but I don't consider it a problem.  We shouldn't
bloat the kernel with too many printks.

> @@ -762,13 +776,16 @@ void fw_node_event(struct fw_card *card, struct fw_node *node, int event)
>  	switch (event) {
>  	case FW_NODE_CREATED:
>  	case FW_NODE_LINK_ON:
> -		if (!node->link_on)
> +		if (!node->link_on) {
> +			fw_notify ("NODE_CREATED/LINKON event with link off\n");
>  			break;
> +		}

This message is superfluous, or a verbose debug message at best.

>  
>  		device = kzalloc(sizeof(*device), GFP_ATOMIC);
> -		if (device == NULL)
> +		if (device == NULL) {
> +			fw_error ("could not allocate fw device\n");
>  			break;
> -
> +		}
>  		/*
>  		 * Do minimal intialization of the device here, the
>  		 * rest will happen in fw_device_init().  We need the

OK.

> diff --git a/drivers/firewire/fw-topology.c b/drivers/firewire/fw-topology.c
> index a348aa5..60632ed 100644
> --- a/drivers/firewire/fw-topology.c
> +++ b/drivers/firewire/fw-topology.c
> @@ -99,8 +99,10 @@ static struct fw_node *fw_node_create(u32 sid, int port_count, int color)
>  
>  	node = kzalloc(sizeof(*node) + port_count * sizeof(node->ports[0]),
>  		       GFP_ATOMIC);
> -	if (node == NULL)
> +	if (node == NULL) {
> +		fw_error ("could not allocate memory for node");
>  		return NULL;
> +	}

This is unnecessary, as the caller of fw_node_create already has an
according log message.
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

