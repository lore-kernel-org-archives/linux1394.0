Message-ID: <504D9C70.5000102@ladisch.de>
Date: Mon, 10 Sep 2012 09:53:20 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [RFC] DMA mapping error check analysis
References: <1346595257.4377.5.camel@lorien2>
	<1347033200.2603.19.camel@lorien2>
In-Reply-To: <1347033200.2603.19.camel@lorien2>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: shuah.khan@hp.com
Cc: linux1394-devel@lists.sf.net, LKML <linux-kernel@vger.kernel.org>, shuahkhan@gmail.com

Shuah Khan wrote:
> I analyzed all calls to dma_map_single() and dma_map_page() in the
> kernel, to see if callers check for mapping errors, before using the
> returned address.
>
> The goal of this analysis is to find drivers that currently do not
> check dma mapping errors, and fix them.
>
> I documented the results of this analysis:
>
> http://linuxdriverproject.org/mediawiki/index.php/DMA_Mapping_Error_Analysis

> File Name                  # of calls  Status 	
> drivers/firewire/core-iso.c   1        Unmap Broken
> drivers/firewire/ohci.c       1        Unmap Broken

In ohci.c, ar_context_release() takes care of cleanup.

In core-iso.c, on failure, the callers are responsible to call
fw_iso_buffer_destroy() eventually.  (ioctl_create_iso_context()
doesn't do this correctly if it's called multiple times.)


Regards,
Clemens

