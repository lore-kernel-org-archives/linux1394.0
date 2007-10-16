Message-ID: <4714F652.1060007@s5r6.in-berlin.de>
Date: Tue, 16 Oct 2007 19:35:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: fix DMA mapping for ar context
References: <tkrat.2493a847503e3d62@s5r6.in-berlin.de>
In-Reply-To: <tkrat.2493a847503e3d62@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux-kernel@vger.kernel.org

I wrote:
> @@ -253,12 +253,6 @@ static int ar_context_add_page(struct ar
>  	if (ab == NULL)
>  		return -ENOMEM;
>  
> -	ab_bus = dma_map_single(dev, ab, PAGE_SIZE, DMA_BIDIRECTIONAL);
[...]

Argh, it's bogus.  ab_bus is used immediately after that.  Correction
follows in a minute.
-- 
Stefan Richter
-=====-=-=== =-=- =----
http://arcgraph.de/sr/



