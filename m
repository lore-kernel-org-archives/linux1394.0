Subject: Re: DMA question
From: Justin Cormack <justin@street-vision.com>
In-Reply-To: <20030218225408.A1121@morpheus>
References: <3E52EC63.6020101@cs.unc.edu>  <20030218225408.A1121@morpheus>
Message-Id: <1046956667.2658.9.camel@lotte>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 05:18:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Hensley <hensley@cs.unc.edu>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-19 at 03:54, Dan Maas wrote:
> * Justin Hensley (hensley@cs.unc.edu) wrote:
> > Is it possible to supply video1394 with the location of it's memory 
> > buffer?  Basically, I'd like to DMA straight from 1394 into a buffer 
> > allocated with glXAllocMemoryNV() for use with NVIDIA's 
> > NV_pixel_data_range extension.  I'm doing some work using the video card 
> > to perform processing, and don't want the processor to waste time 
> > copying buffers.
> 
> This is theoretically possible but not currently implemented. I have
> been thinking about zero-copy DMA for rawiso (our new generic
> isochronous API). It may be a while before I have time to work on it
> again though...

I dont think it is theoretically possible actually, as
glXAllocMemoryNV() appears to allocate memory on the graphica card. You
cant do O_DIRECT io into it anyway, apparently.

Justin





