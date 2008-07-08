Message-ID: <4873F05C.8070404@s5r6.in-berlin.de>
Date: Wed, 09 Jul 2008 00:55:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] fw_send_request_sync()
References: <20080708184212.GA30321@redhat.com>
	<4873EF88.5070604@s5r6.in-berlin.de>
In-Reply-To: <4873EF88.5070604@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I think
> int fw_run_transaction(struct fw_card *card,
>     int tcode, int node_id, int generation, int speed,
>     unsigned long long offset, void *data, size_t length);
> or something like that would be clearer.  Return value would be rcode or 
> -ERRNO.  Or there would be another parameter int *rcode if necessary.
> 
> If all callers are high-level enough, the card/ node_id/ generation/ 
> speed parameters could be replaced by an fw_device parameter.

PS:  I will simply try this out myself on top of your patch to see if 
that would really be an improvement or not.
-- 
Stefan Richter
-=====-==--- -=== -=--=
http://arcgraph.de/sr/



