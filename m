Subject: Re: [PATCH] ieee1394: sbp2: stricter dma_sync
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <489C9F88.1010901@s5r6.in-berlin.de>
References: <tkrat.768de7e4b028b713@s5r6.in-berlin.de>
	<1217877676.3318.32.camel@localhost.localdomain>
	<48975F5F.90906@s5r6.in-berlin.de> <489845FC.4080104@panasas.com>
	<48986B55.80403@s5r6.in-berlin.de> <489871B7.5050904@panasas.com>
	<tkrat.4aaf6794a4dd49c1@s5r6.in-berlin.de>
	<1218222854.4801.6.camel@dmoore.corp.google.com>
	<489C9F88.1010901@s5r6.in-berlin.de>
Date: Fri, 08 Aug 2008 12:46:19 -0700
Message-Id: <1218224779.4801.11.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2008-08-08 at 21:33 +0200, Stefan Richter wrote:
> The remaining buffers which are dma_map_*()ed either need to be accessed 
>   by the CPU only outside of the dma_map_*()/ dma_unmap_*() pairs, or we 
> need to add dma_sync_*() pairs around any intervening CPU accesses.

Yeah, I think we need to sync them.

The good news is that doing that sync should fit nicely with my current
work to move most of the IR descriptor processing to user-context.

-David




