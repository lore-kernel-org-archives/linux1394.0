Message-ID: <4642DD0B.2060802@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 10:51:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/9] Add a comment to describe why we split the sg list.
References: <11787529952207-git-send-email-krh@redhat.com>
	<11787530023454-git-send-email-krh@redhat.com>
	<11787530031570-git-send-email-krh@redhat.com>
	<11787530031450-git-send-email-krh@redhat.com>
In-Reply-To: <11787530031450-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
>  	 * Convert the scatterlist to an sbp2 page table.  If any
> -	 * scatterlist entries are too big for sbp2 we split the as we go.
> +	 * scatterlist entries are too big for sbp2 we split the as we
                                                             ^^^^
                                                             them

> +	 * go.  Even if we ask the SCSI layer to not give us sg
> +	 * elements larger than 65535 bytes, dma_map_sg() can join
> +	 * some entries to optimize the mapping.

How about "[...] Even when we ask the block I/O layer to not give us sg
elements larger than 65535 bytes, some IOMMUs may merge sg elements
during DMA mapping, and Linux currently doesn't prevent this."
-- 
Stefan Richter
-=====-=-=== -=-= -=-=-
http://arcgraph.de/sr/



