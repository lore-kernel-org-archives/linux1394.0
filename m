Date: Sat, 6 Nov 2010 15:40:41 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: net: fix memory leak at transmit errors
In-Reply-To: <tkrat.4ff6ec3977b5a1ae@s5r6.in-berlin.de>
Message-ID: <tkrat.f45d865ab7388683@s5r6.in-berlin.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.b4caa90db1e2f1b2@s5r6.in-berlin.de>
	<tkrat.4ff6ec3977b5a1ae@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  6 Nov, Stefan Richter wrote:
> Also, count stats.tx_dropped and stats.tx_errors.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/net.c |   35 +++++++++++++++++++++++++++++++----
>  1 file changed, 31 insertions(+), 4 deletions(-)
> 
> Index: b/drivers/firewire/net.c
> ===================================================================
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
> @@ -974,17 +974,44 @@ static void fwnet_transmit_packet_done(s
>  		fwnet_free_ptask(ptask);
>  }
>  
> +static void fwnet_transmit_packet_failed(struct fwnet_packet_task *ptask)
> +{
> +	struct fwnet_device *dev = ptask->dev;
> +	unsigned long flags;
> +	bool free;
> +
> +	spin_lock_irqsave(&dev->lock, flags);
> +
> +	/* One fragment failed; don't try to send remaining fragments. */
> +	ptask->outstanding_pkts = 0;
> +
> +	/* Check whether we or the networking TX soft-IRQ is last user. */
> +	free = !list_empty(&ptask->pt_link);
> +
> +	list_del(&ptask->pt_link);
> +	dev->netdev->stats.tx_dropped++;
> +	dev->netdev->stats.tx_errors++;
> +
> +	spin_unlock_irqrestore(&dev->lock, flags);
> +
> +	if (free)
> +		fwnet_free_ptask(ptask);
> +}
> +
>  static void fwnet_write_complete(struct fw_card *card, int rcode,
>  				 void *payload, size_t length, void *data)
>  {
>  	struct fwnet_packet_task *ptask = data;
>  	static unsigned long j;
>  
> -	if (rcode == RCODE_COMPLETE)
> +	if (rcode == RCODE_COMPLETE) {
>  		fwnet_transmit_packet_done(ptask);
> -	else if (printk_timed_ratelimit(&j, 20 * 1000))
> -		fw_error("fwnet_write_complete: failed: %x\n", rcode);
> -		/* ??? error recovery */
> +	} else {
> +		/* FIXME: stop queue, retry, restart queue...? */
> +		fwnet_transmit_packet_failed(ptask);
> +		if (printk_timed_ratelimit(&j, 20 * 1000))
> +			fw_error("fwnet_write_complete: failed: %x\n", rcode);
> +	}
>  }
>  
>  static int fwnet_send_packet(struct fwnet_packet_task *ptask)
> 


Alas this does not work as advertized, or it is not enough.

I applied the following debug patch:

--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -898,8 +898,15 @@ static struct kmem_cache *fwnet_packet_t
 
 static void fwnet_free_ptask(struct fwnet_packet_task *ptask)
 {
+	struct fwnet_device *dev = ptask->dev;
+	unsigned long flags;
+
 	dev_kfree_skb_any(ptask->skb);
 	kmem_cache_free(fwnet_packet_task_cache, ptask);
+
+	spin_lock_irqsave(&dev->lock, flags);
+	dev->netdev->stats.tx_aborted_errors--; // debug balance with fwnet_tx
+	spin_unlock_irqrestore(&dev->lock, flags);
 }
 
 static int fwnet_send_packet(struct fwnet_packet_task *ptask);
@@ -1002,15 +1009,13 @@ static void fwnet_write_complete(struct 
 				 void *payload, size_t length, void *data)
 {
 	struct fwnet_packet_task *ptask = data;
-	static unsigned long j;
 
 	if (rcode == RCODE_COMPLETE) {
 		fwnet_transmit_packet_done(ptask);
 	} else {
 		/* FIXME: stop queue, retry, restart queue...? */
 		fwnet_transmit_packet_failed(ptask);
-		if (printk_timed_ratelimit(&j, 20 * 1000))
-			fw_error("fwnet_write_complete: failed: %x\n", rcode);
+		fw_error("fwnet_write_complete: failed: %x\n", rcode);
 	}
 }
 
@@ -1275,6 +1280,8 @@ static netdev_tx_t fwnet_tx(struct sk_bu
 	/* serialize access to peer, including peer->datagram_label */
 	spin_lock_irqsave(&dev->lock, flags);
 
+	net->stats.tx_aborted_errors++; // debug balance with fwnet_free_ptask
+
 	/*
 	 * Set the transmission type for the packet.  ARP packets and IP
 	 * broadcast packets are sent via GASP.



Then I watched /sys/class/net/firewire0/statistics/tx_* and saw
tx_aborted_errors always return to 0 when the box received a large file,
but slowly creep to 309 when it sent a 567 MiB large file (and stay
there after the file was sent).

During the file transmission, "fwnet_write_complete: failed: 20" was
logged exactly 309 times.  What a coincidence.

I guess my copy-and-paste of the TX soft-IRQ concurrency check from
fwnet_transmit_packet_done into fwnet_transmit_packet_failed contains a
mistake.
-- 
Stefan Richter
-=====-==-=- =-== --==-
http://arcgraph.de/sr/




