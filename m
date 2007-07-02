Message-ID: <59ad55d30707021229k7fa94185j25adb7adbcb22fe0@mail.gmail.com>
Date: Mon, 2 Jul 2007 15:29:17 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 1/3] firewire: fw-sbp2: fix DMA mapping of S/G tables
In-Reply-To: <tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
	<46893D66.1090001@s5r6.in-berlin.de>
	<tkrat.baf05b9df4958a6a@s5r6.in-berlin.de>
	<tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/2/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>   - The CPU must not touch the buffer after it was DMA-mapped.
>   - The size argument of dma_unmap_single(...page_table...) was bogus.
>   - Move a comment closer to the code to which it refers to.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> Instead of storing the size of the mapped part of the table,
> should we simply map and unmap the whole sizeof(orb->page_table)?

Yeah, that's simpler let's just do that instead.  Patch looks good to
me, but reminds me of something Pete Zaitcev brought up when he
reviewed the stack...

>  drivers/firewire/fw-sbp2.c |   22 ++++++++++------------
>  1 file changed, 10 insertions(+), 12 deletions(-)
>
> Index: linux/drivers/firewire/fw-sbp2.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-sbp2.c
> +++ linux/drivers/firewire/fw-sbp2.c
> @@ -222,6 +222,7 @@ struct sbp2_command_orb {
>
>         struct sbp2_pointer page_table[SG_ALL] __attribute__((aligned(8)));
>         dma_addr_t page_table_bus;
> +       size_t page_table_size;
>  };
>
>  /*
> @@ -887,7 +888,7 @@ complete_command_orb(struct sbp2_orb *ba
>
>         if (orb->page_table_bus != 0)
>                 dma_unmap_single(device->card->device, orb->page_table_bus,
> -                                sizeof(orb->page_table_bus), DMA_TO_DEVICE);
> +                                orb->page_table_size, DMA_TO_DEVICE);
>
>         orb->cmd->result = result;
>         orb->done(orb->cmd);
> @@ -902,7 +903,6 @@ static int sbp2_command_orb_map_scatterl
>         struct fw_device *device = fw_device(unit->device.parent);
>         struct scatterlist *sg;
>         int sg_len, l, i, j, count;
> -       size_t size;
>         dma_addr_t sg_addr;
>
>         sg = (struct scatterlist *)orb->cmd->request_buffer;
> @@ -950,8 +950,14 @@ static int sbp2_command_orb_map_scatterl
>                         j++;
>                 }
>         }
> -
> -       size = sizeof(orb->page_table[0]) * j;
> +       orb->page_table_size = sizeof(orb->page_table[0]) * j;
> +       fw_memcpy_to_be32(orb->page_table, orb->page_table,
> +                         orb->page_table_size);

... we should just byteswap on the fly as we fill out the page table
(and the other parts of the orbs) instead of this after-the-fact
swapping.  That will allow us to annotate the page table and orb
fields as __be32 too.

Kristian



