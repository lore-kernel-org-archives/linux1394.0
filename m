Message-ID: <4873EF88.5070604@s5r6.in-berlin.de>
Date: Wed, 09 Jul 2008 00:51:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] fw_send_request_sync()
References: <20080708184212.GA30321@redhat.com>
In-Reply-To: <20080708184212.GA30321@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> +void fw_send_request_sync ( struct fw_sync_transaction *t )
> +{
> +	init_completion(&t->done);
> +	do {
> +		fw_send_request(t->card, &t->transaction, t->tcode, t->node_id,
> +				t->generation, t->speed, t->offset, t->in_data,
> +				t->in_length, send_request_sync_callback, t);
> +		wait_for_completion(&t->done);
> +	} while (t->rcode == RCODE_BUSY);
> +}

If the remote node's link or transaction layer hangs, the kernel will 
hang too until the node is unplugged.

> +void fw_send_request_sync(struct fw_sync_transaction *);

I think
int fw_run_transaction(struct fw_card *card,
	int tcode, int node_id, int generation, int speed,
	unsigned long long offset, void *data, size_t length);
or something like that would be clearer.  Return value would be rcode or 
-ERRNO.  Or there would be another parameter int *rcode if necessary.

If all callers are high-level enough, the card/ node_id/ generation/ 
speed parameters could be replaced by an fw_device parameter.
-- 
Stefan Richter
-=====-==--- -=== -=--=
http://arcgraph.de/sr/



