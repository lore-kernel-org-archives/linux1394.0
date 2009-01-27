Message-ID: <497F32D5.1030304@s5r6.in-berlin.de>
Date: Tue, 27 Jan 2009 17:14:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: kernel BUG at drivers/ieee1394/dma.c:173!
References: <1233053211.5434.9.camel@monster.ev>
In-Reply-To: <1233053211.5434.9.camel@monster.ev>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: valery.bickov@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

Valery A. Bickov wrote:
> kernel BUG at drivers/ieee1394/dma.c:173!
...
> RIP: 0010:[<ffffffffa000ea7e>]  [<ffffffffa000ea7e>] dma_region_offset_to_bus+0x4e/0x60 [ieee1394]
...
> Call Trace:
>  [<ffffffffa098d2d2>] ? video1394_ioctl+0x542/0x1970 [video1394]

That's
	BUG_ON(i >= dma->n_dma_pages);
in dma_region_find(), and i is supposed to be the index of a page in the
DMA buffer.  i >= dma->n_dma_pages means that the caller looked for an
address which is outside of the buffer.

A video1394 capture client could get into this either via
initialize_dma_ir_prg() = VIDEO1394_IOC_LISTEN_CHANNEL or
reprogram_dma_ir_prg() = VIDEO1394_IOC_LISTEN_QUEUE_BUFFER.

Could you find out which one of these triggers the bug, or better yet,
what sequence of ioctls or perhaps what sequence of libdc1394 calls lead
to it?

A side note:

The BUG_ON in dma_region_find() is a very bad choice (apparently made by
the original authors of the ieee1394/dma facility right from the start).
 dma_region_find() should instead return an error and all its callers
(and their callers...) should handle it as best as they can.

So the proper fix would be to rewrite this part of the stack to enable
error handling.  But a more realistic fix is to get drivers/firewire
ready for public consumption and turn the lights off at drivers/ieee1394...
-- 
Stefan Richter
-=====-==--= ---= ==-==
http://arcgraph.de/sr/



