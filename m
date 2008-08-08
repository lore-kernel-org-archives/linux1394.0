Subject: Re: [PATCH] ieee1394: sbp2: stricter dma_sync
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.4aaf6794a4dd49c1@s5r6.in-berlin.de>
References: <tkrat.768de7e4b028b713@s5r6.in-berlin.de>
	<1217877676.3318.32.camel@localhost.localdomain>
	<48975F5F.90906@s5r6.in-berlin.de> <489845FC.4080104@panasas.com>
	<48986B55.80403@s5r6.in-berlin.de> <489871B7.5050904@panasas.com>
	<tkrat.4aaf6794a4dd49c1@s5r6.in-berlin.de>
Date: Fri, 08 Aug 2008 12:14:14 -0700
Message-Id: <1218222854.4801.6.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2008-08-08 at 13:59 +0200, Stefan Richter wrote:

> Two dma_sync_single_for_cpu() were called in the wrong place.
> Luckily they were merely for DMA_TO_DEVICE, hence nobody noticed.
> 

Speaking of dma_sync, I don't see _any_ dma_sync* function calls in the
Juju codebase.  That can't be correct, can it?

At a minimum, it seems like the iso payload ought to have some since the
buffers remain mapped throughout streaming.

-David




