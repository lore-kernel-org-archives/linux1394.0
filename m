From: Arne Caspari <arnem@Informatik.Uni-Bremen.DE>
Subject: Re: DMA question
Message-ID: <20030306150945.GA27465@localhost>
References: <3E52EC63.6020101@cs.unc.edu> <20030218225408.A1121@morpheus> <1046956667.2658.9.camel@lotte>
Mime-Version: 1.0
In-Reply-To: <1046956667.2658.9.camel@lotte>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 07:11:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from Justin Cormack (justin@street-vision.com):

> On Wed, 2003-02-19 at 03:54, Dan Maas wrote:
> > * Justin Hensley (hensley@cs.unc.edu) wrote:
> > > Is it possible to supply video1394 with the location of it's memory 
> > > buffer?  Basically, I'd like to DMA straight from 1394 into a buffer 
> > > allocated with glXAllocMemoryNV() for use with NVIDIA's 
> > > NV_pixel_data_range extension.  I'm doing some work using the video card 
> > > to perform processing, and don't want the processor to waste time 
> > > copying buffers.
> > 
> > This is theoretically possible but not currently implemented. I have
> > been thinking about zero-copy DMA for rawiso (our new generic
> > isochronous API). It may be a while before I have time to work on it
> > again though...
> 
> I dont think it is theoretically possible actually, as
> glXAllocMemoryNV() appears to allocate memory on the graphica card. You
> cant do O_DIRECT io into it anyway, apparently.
> 
> Justin
>

On Windows(TM) systems, there is no problem in doing DMA to the graphics card memory. 

Sad to see the linux driver architecture is far behind the Windows one. 

Best regards, 

Arne Caspari 



