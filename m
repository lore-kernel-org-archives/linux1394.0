Message-ID: <59ad55d30701221314m69531cabuf34e201fef66279@mail.gmail.com>
Date: Mon, 22 Jan 2007 16:14:19 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 4/7] firewire: consistent usage of node_id
In-Reply-To: <tkrat.a2f81a4065d7bfa0@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
	<tkrat.a2f81a4065d7bfa0@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> --- linux.orig/drivers/firewire/fw-card.c       2007-01-21 20:08:11.000000000 +0100
> +++ linux/drivers/firewire/fw-card.c    2007-01-21 20:08:26.000000000 +0100
> @@ -232,7 +232,7 @@ fw_card_irm_work(struct work_struct *wor
>
>         spin_unlock_irqrestore(&card->lock, flags);
>
> -       if (new_irm_id > 0) {
> +       if (new_irm_id > (0 | LOCAL_BUS)) {
>                 fw_notify("Trying to become root (card %d)\n", card->index);
>                 fw_send_force_root(card, new_irm_id, generation);
>                 fw_core_initiate_bus_reset(card, 1);

This one looks kinda funky.  I initialize new_irm_id to -1, and if it
doesn't change, it means that we don't need to issue a bus reset. Thus
the >0 check.  However, just today I changed this to check if it is
different from the current root node ID instead of the -1 trick.  That
fixed a problem with the new bus management code where we could issue
a reset to set the gap count but then forget to also set the root
hold-off bit.  So when I merge the bus management work the >0 will go
away.

> Index: linux/drivers/firewire/fw-ohci.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-ohci.c       2007-01-21 20:08:23.000000000 +0100
> +++ linux/drivers/firewire/fw-ohci.c    2007-01-21 20:08:27.000000000 +0100
> @@ -832,9 +832,10 @@ ohci_enable_phys_dma(struct fw_card *car
>         struct fw_ohci *ohci = fw_ohci(card);
>         unsigned long flags;
>         int retval = 0;
> +       int id;

I'd call this one phy_id, just to make it clear that that's what it is.

> -       /* FIXME: make sure this bitmask is cleared when we clear the
> -        * busReset interrupt bit. */
> +       /* FIXME:  Make sure this bitmask is cleared when we clear the busReset
> +        * interrupt bit.  Clear physReqResourceAllBuses on bus reset. */
>
>         spin_lock_irqsave(&ohci->lock, flags);
>
> @@ -843,12 +844,12 @@ ohci_enable_phys_dma(struct fw_card *car
>                 goto out;
>         }
>
> -       if (node_id < 32) {
> -               reg_write(ohci, OHCI1394_PhyReqFilterLoSet, 1 << node_id);
> -       } else {
> -               reg_write(ohci, OHCI1394_PhyReqFilterHiSet,
> -                         1 << (node_id - 32));
> -       }
> +       id = (node_id & 0xffc0) == LOCAL_BUS ? node_id & 0x3f : 63;

Falling back to phy_id 63 sets the phy request filter to accept all
requests from all non-local buses, was that your intention?  I think
falling back to just not enabling anything in this case (ie. 'goto
out;') is a more conservative choice, but I don't think this case will
ever be hit (are there *any* bridge devices out there?).

Other than that, the patch looks good.

cheers,
Kristian



