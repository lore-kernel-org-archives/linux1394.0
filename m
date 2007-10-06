Message-ID: <4708052F.7050504@s5r6.in-berlin.de>
Date: Sat, 06 Oct 2007 23:59:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/7] firewire: hack to prevent attempts to use a NULL
	irm_node.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202325.29219.47690.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006202325.29219.47690.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> In the end we should probably allow a bus not to have any
> isochronous support, but this kludge is still better than
> dereferencing a NULL pointer on every occasion.
[...]
> @@ -293,7 +293,12 @@ static struct fw_node *build_tree(struct fw_card *card,
>  	}
>  
>  	card->root_node = node;
> -	card->irm_node = irm_node;
> +	if (irm_node)
> +		card->irm_node = irm_node;
> +	else {
> +		fw_error ("no IRM - faking irm_node to root (0x%04x).\n", node->node_id);
> +		card->irm_node = node;
> +	}
>  	card->gap_count = gap_count;
>  	card->beta_repeaters_present = beta_repeaters_present;

If card->irm_node == NULL, then you also have to switch off all of the
bus management code.  As a bonus, this will prevent NULL pointer
dereferences due to card->irm_node == NULL in fw-card.c.

Then the only remaining potential NULL pointer dereference is in
fw-cdev.c and can be fixed, e.g. like this:
	event->irm_node_id = card->irm_node ?
			card->irm_node->node_id : LOCAL_BUS | 63;
-- 
Stefan Richter
-=====-=-=== =-=- --==-
http://arcgraph.de/sr/

