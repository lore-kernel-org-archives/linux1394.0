From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: DMA question
Message-ID: <20030218225408.A1121@morpheus>
References: <3E52EC63.6020101@cs.unc.edu>
Mime-Version: 1.0
In-Reply-To: <3E52EC63.6020101@cs.unc.edu>; from hensley@cs.unc.edu on Tue, Feb 18, 2003 at 09:30:59PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 18 22:46:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Hensley <hensley@cs.unc.edu>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

* Justin Hensley (hensley@cs.unc.edu) wrote:
> Is it possible to supply video1394 with the location of it's memory 
> buffer?  Basically, I'd like to DMA straight from 1394 into a buffer 
> allocated with glXAllocMemoryNV() for use with NVIDIA's 
> NV_pixel_data_range extension.  I'm doing some work using the video card 
> to perform processing, and don't want the processor to waste time 
> copying buffers.

This is theoretically possible but not currently implemented. I have
been thinking about zero-copy DMA for rawiso (our new generic
isochronous API). It may be a while before I have time to work on it
again though...

Just curious, are you using video1394 to transmit DV, or something
else?

Regards,
Dan



