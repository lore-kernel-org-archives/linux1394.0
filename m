Message-ID: <47080FF4.5010901@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 00:45:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/7] firewire: in-code doc updates.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202331.29219.30250.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006202331.29219.30250.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> --- a/drivers/firewire/fw-topology.c
> +++ b/drivers/firewire/fw-topology.c
> @@ -162,7 +162,7 @@ static void update_hop_count(struct fw_node *node)
>   * This function builds the tree representation of the topology given
>   * by the self IDs from the latest bus reset.  During the construction
>   * of the tree, the function checks that the self IDs are valid and
> - * internally consistent.  On succcess this funtions returns the
> + * internally consistent.  On succcess this function returns the
>   * fw_node corresponding to the local card otherwise NULL.
>   */
>  static struct fw_node *build_tree(struct fw_card *card,

OK.

> @@ -211,7 +211,9 @@ static struct fw_node *build_tree(struct fw_card *card,
>  		 */
>  		for (i = 0, h = &stack; i < child_port_count; i++)
>  			h = h->prev;
> -		child = fw_node(h);
> +		child = fw_node(h);	/* Meaningless when stack is empty,
> +					 * but not a problem since there can
> +					 * be no child in that case. */
>  
>  		node = fw_node_create(q, port_count, card->color);
>  		if (node == NULL) {

This comment goes against fw-topology.c's == CodingStyle's comment
style.  But more importantly, it doesn't make anything clearer (to me at
least).
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

