Message-ID: <48832DA5.9040308@s5r6.in-berlin.de>
Date: Sun, 20 Jul 2008 14:20:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch v2] fw_send_request_sync()
References: <20080717194730.GA30531@redhat.com>
	<487FCC5F.1030804@s5r6.in-berlin.de>
	<tkrat.3ed174005422d656@s5r6.in-berlin.de>
In-Reply-To: <tkrat.3ed174005422d656@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> --- linux.orig/drivers/firewire/fw-device.c
> +++ linux/drivers/firewire/fw-device.c
> @@ -384,27 +384,18 @@ static struct device_attribute fw_device
>  static int
>  read_rom(struct fw_device *device, int generation, int index, u32 *data)
>  {
...
> +	rcode = fw_run_transaction(device->card, TCODE_READ_QUADLET_REQUEST,
> +			device->node_id, generation, device->max_speed,
> +			(CSR_REGISTER_BASE | CSR_CONFIG_ROM) + index * 4,
> +			data, 4);
> +	*data = be32_to_cpu((__be32)*data);

Should be
	*data = be32_to_cpu(*(__be32 *)data);
-- 
Stefan Richter
-=====-==--- -=== =-=--
http://arcgraph.de/sr/



