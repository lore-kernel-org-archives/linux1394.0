Date: Sun, 4 Mar 2007 14:45:18 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Juju isochronous receive
In-Reply-To: <tkrat.50be73fbcb0c7347@s5r6.in-berlin.de>
Message-ID: <tkrat.48fc2d0b3f529564@s5r6.in-berlin.de>
References: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
	<tkrat.50be73fbcb0c7347@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On 21 Feb, I wrote:
> I also pushed out the following trivial patch:
> 
> 
> Date: Wed Feb 21 13:05:10 CET 2007
> From: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Subject: firewire: adjust whitespace
> 
> Remove space before tab and trailing whitespace.
> Unify indentation of goto target labels.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/fw-device.c |    6 ++--
>  drivers/firewire/fw-ohci.c   |   46 ++++++++++++++++-------------------
>  2 files changed, 25 insertions(+), 27 deletions(-)


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: adjust whitespace

I missed one line in the previous cleanup.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux-2.6.21-rc2/drivers/firewire/fw-iso.c
===================================================================
--- linux-2.6.21-rc2.orig/drivers/firewire/fw-iso.c
+++ linux-2.6.21-rc2/drivers/firewire/fw-iso.c
@@ -47,7 +47,7 @@ fw_iso_buffer_init(struct fw_iso_buffer 
 		buffer->pages[i] = alloc_page(GFP_KERNEL | GFP_DMA32 | __GFP_ZERO);
 		if (buffer->pages[i] == NULL)
 			goto out_pages;
-		
+
 		address = dma_map_page(card->device, buffer->pages[i],
 				       0, PAGE_SIZE, direction);
 		if (dma_mapping_error(address)) {



-- 
Stefan Richter
-=====-=-=== --== --=--
http://arcgraph.de/sr/




