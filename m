Date: Sun, 26 Oct 2008 12:09:25 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] fix struct fw_node memory leak
In-Reply-To: <20081016220015.GB3369@redhat.com>
Message-ID: <tkrat.66ced0b5c0091055@s5r6.in-berlin.de>
References: <20081016220015.GB3369@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 16 Oct, Jay Fenlason wrote:
> With the bus_resets patch applied, it is easy to see this memory leak
> by repeatedly resetting the firewire bus while running slabtop in
> another window.  Just watch kmalloc-32 grow and grow...
> 
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>
> 
> --- linux-for-next/drivers/firewire/fw-topology.c	2008-10-07 13:43:46.000000000 -0400
> +++ node-leak/drivers/firewire/fw-topology.c	2008-10-16 15:59:18.000000000 -0400
> @@ -413,7 +413,7 @@ static void
>  update_tree(struct fw_card *card, struct fw_node *root)
>  {
>  	struct list_head list0, list1;
> -	struct fw_node *node0, *node1;
> +	struct fw_node *node0, *node1, *next1;
>  	int i, event;
>  
>  	INIT_LIST_HEAD(&list0);
> @@ -485,7 +485,9 @@ update_tree(struct fw_card *card, struct
>  		}
>  
>  		node0 = fw_node(node0->link.next);
> -		node1 = fw_node(node1->link.next);
> +		next1 = fw_node(node1->link.next);
> +		fw_node_put(node1);
> +		node1 = next1;
>  	}
>  }
>  

Good work.  Committed to linux1394-2.6.git.  This and "Survive more than
256 bus resets" should go to mainline 2.6.28-rcX soon, and subsequently
to 2.6.27.y.
-- 
Stefan Richter
-=====-==--- =-=- ==-=-
http://arcgraph.de/sr/




