Message-ID: <48FCEE83.7070506@s5r6.in-berlin.de>
Date: Mon, 20 Oct 2008 22:48:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Patch] firewire: improve refcounting of fw_card
References: <20081020191213.GA12720@redhat.com>
In-Reply-To: <20081020191213.GA12720@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> We may want to avoid rescheduling the work if the card is being shut
> down, but that's an additional patch.

I don't think this is worth to optimize.  All except one place schedule 
the work without delay, and that one place is irrelevant for the most 
common way to shutdown the card, which is system shutdown.

> @@ -207,6 +207,7 @@ fw_card_bm_work(struct work_struct *work
>  
>  	if (local_node == NULL) {
>  		spin_unlock_irqrestore(&card->lock, flags);
> +		fw_card_put(card);
>  		return;
>  	}
>  	fw_node_get(local_node);

All exit points of fw_card_bm_work now have in common that they need to 
put the card.  Hence they should be changed into a "goto out_put_card" 
with a single place where the card reference is given up.

Actually the place in fw_card_bm_work where it rearms itself is a tiny 
bit different, but see below.

> @@ -552,7 +555,10 @@ fw_core_handle_bus_reset(struct fw_card 
>  	smp_wmb();
>  	card->generation = generation;
>  	card->reset_jiffies = jiffies;
> -	schedule_delayed_work(&card->work, 0);
> +	fw_card_get(card);
> +	scheduled = schedule_delayed_work(&card->work, 0);
> +	if (!scheduled)
> +		fw_card_put(card); /* FIXME: more cleanup on error? */
>  
>  	local_node = build_tree(card, self_ids, self_id_count);
>  

The get/schedule/put-if-necessary mantra could be factored into a helper 
to possibly good effect:  Less code duplication, lower line count.  This 
would also change the fw_card_bm_work rearming branch so that it has to 
exit like before to the common point where node references are put down. 
I can try such a cleanup (unless you are inclined to do that) after I 
verified your fw_node_put patch.

On the "FIXME: more cleanup on error?":  If you encounter "!scheduled" 
situations in kernel code which uses the workqueue API, then those are 
very often not necessarily errors.  The work may simply have already 
been scheduled for a good reason.  card->work in particular is scheduled
   - by itself in the context of the global workqueue (which is
     multithreaded on MP machines),
   - by the root node's device work in the context of the global
     workqueue,
   - by the bus reset handler tasklet.
So, card->work too is a workqueue job which validly can be scheduled 
more than once before execution.

Overall, the patch doesn't do much for kernel versions which provide 
cancel_delayed_work_sync.  However, if it can be written with fewer 
duplication I would pick it up.  I gather it would help to let certain 
distributor backports deviate less from mainline, which would be A Good 
Thing per se.

A note on the formalities of patch postings:  If you send patches to 
people who receive lots of those, you get bonus points if you observe 
the order of changelog vs. extras like diffstat as laid out in 
http://userweb.kernel.org/~akpm/stuff/tpp.txt .  (I receive only few 
patches hence it doesn't matter to me.)
-- 
Stefan Richter
-=====-==--- =-=- =-=--
http://arcgraph.de/sr/



