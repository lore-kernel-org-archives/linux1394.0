Date: Mon, 5 Mar 2007 03:44:52 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] ieee1394: ohci1394: add reg_flush, remove bogus barriers
In-Reply-To: <tkrat.d79e708fd3f5b582@s5r6.in-berlin.de>
Message-ID: <tkrat.c70ebf03a060487a@s5r6.in-berlin.de>
References: <tkrat.d79e708fd3f5b582@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote:
> @@ -1521,7 +1513,7 @@ static int ohci_iso_recv_start(struct hp
>  
>  	if (sync != -1) {
>  		/* set sync flag on first DMA descriptor */
> -		struct dma_cmd *cmd = &recv->block[recv->block_dma];
> + 		struct dma_cmd *cmd = &recv->block[recv->block_dma];
>  		cmd->control |= cpu_to_le32(DMA_CTL_WAIT);
>  
>  		/* match sync field */

Ignore this hunk.
-- 
Stefan Richter
-=====-=-=== --== --=-=
http://arcgraph.de/sr/




