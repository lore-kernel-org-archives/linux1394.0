From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <20030709142712.A13057@morpheus>
References: <etmngvkjvj58dlvnnk1cd0f5870kesa8d0@4ax.com> <7068.1057745026@www63.gmx.net>
Mime-Version: 1.0
In-Reply-To: <7068.1057745026@www63.gmx.net>; from a.neundorf-work@gmx.net on Wed, Jul 09, 2003 at 12:03:46PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 11:28:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: Bernhard Brunner <brn@iis.fhg.de>, linux1394-devel@lists.sourceforge.net

> Did you already try my patch from yesterday ? 
> For me it brought a *huge* improvement. Try iso_recv_init() with 
> RAW1394_DMA_PACKET_PER_BUFFER and irq_interval > 1, I use 10 here. 

Hi Alex and Bernhard - Please bear with me here - I committed part of
Alex's patch (RECV_FLUSH) yesterday, but ran out of time working on
the DMA mode selection.

As you have both discovered, it is very important to have
packet-per-buffer mode with an irq_interval greater than 1. I want to
modify Alex's patch a little bit though, because I fear
"packet-per-buffer" and "buffer-fill" are really too specific to the
OHCI chipset. (theoretically we want to support both OHCI and
PCILynx). Also, "buffer-fill" mode really should change the meaning of
irq_interval to be in units of buffers rather than packets.

Instead of explicitly saying "packet-per-buffer/buffer-fill", I am
working on a patch that offers two ISO reception modes: "packet" mode
and "buffer" mode. This is similar to Alex's patch, but it is more
explicit: in "packet" mode, irq_interval will correspond exactly to a
number of packets, and in "buffer" mode, irq_interval will correspond
exactly to a set number of memory buffers. There will be controls for
the number of info structs allocated, and the size of each block in
"buffer-fill" mode.

(this work is leading up to zero-copy DMA to/from user buffers,
btw... also I plan to remove the limitation of not allowing packets
that are larger than a page or cross a page boundary)

I am also aware of the problem in buffer-fill mode of running out of
packet info structs. With the new DMA patch I am working on, it will
be possible to specify the number of info structs separately from the
size of the buffer. I think this is a better solution than dynamic
allocation of info structs. Dynamic allocation brings in a lot of
performance and throttling issues that I'd rather not deal with.

Regards,
Dan



