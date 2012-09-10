Date: Mon, 10 Sep 2012 21:28:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [RFC] DMA mapping error check analysis
Message-ID: <20120910212804.30342e41@stein>
In-Reply-To: <504E267A.8060307@ladisch.de>
References: <1346595257.4377.5.camel@lorien2>
	<1347033200.2603.19.camel@lorien2> <504D9C70.5000102@ladisch.de>
	<1347290775.3071.1.camel@lorien2> <20120910191739.77d59f65@stein>
	<504E267A.8060307@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: shuahkhan@gmail.com, shuah.khan@hp.com, LKML <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sf.net

On Sep 10 Clemens Ladisch wrote:
> fw_iso_buffer_map_dma() maps as many pages as it can, and saves in
> ->page_count_mapped how many pages need unmapping.
> 
> When fw_iso_buffer_map_dma() fails, ioctl_create_iso_context() does _not_
> call fw_iso_buffer_destroy() but takes care to not change the cdev's
> state in any other way.  So ioctl_create_iso_context() can be called
> again and will then call fw_iso_buffer_map_dma(), which will happily
> map the pages a second time, overwriting the previous mapped addresses.

Indeed; thank you.  I make a note to fix this when I get some time.
-- 
Stefan Richter
-=====-===-- =--= -=-=-
http://arcgraph.de/sr/

