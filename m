Subject: Re: IRQ rate for DV
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.44.0210251312020.1740-100000@jeckle.adv>
References: <Pine.LNX.4.44.0210251312020.1740-100000@jeckle.adv>
Message-Id: <1035557096.2102.7.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 07:53:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-10-25 at 09:50, Matthew Spencer wrote:
> 
> Hi all,
> I would like to suggest a possible change to the receiver of the dv1394 
> that may relieve my problem with high interrupt and memcpy usage.
> 
> Would it be possible to use the IR Dual-Buffer mode for packet reception,  
> keeping the first buffer length at 8 bytes (for the header) and 
> leaving the second buffer for payload. 

Yes, that is possible.

> This would strip out all empty packets for us an mean that the memcpy in 
> frame_put_packet was no longer necessary.

The frame_put_packet is not simply a memcpy; it also puts the block in
the proper place in the DV frame. Without it, if a packet is dropped,
then all subsequent packets in the frame are misaligned. I guess that's
not too big of a deal because the user space memory is divided up into
virtual frame-sized chunks anyway. Also, decoders rely upon these DIF
identifiers as well instead of just ordinal position of blocks. DMA
could then write straight into user mem, which could be mmap-ed. I'll
give it a shot.






