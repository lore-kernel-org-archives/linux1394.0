From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: IRQ rate for DV
In-Reply-To: <1035557096.2102.7.camel@kino.dennedy.org>
Message-ID: <Pine.LNX.4.44.0210251559420.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 08:03:02 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 25 Oct 2002, Dan Dennedy wrote:

> On Fri, 2002-10-25 at 09:50, Matthew Spencer wrote:
> > 
> > Hi all,
> > I would like to suggest a possible change to the receiver of the dv1394 
> > that may relieve my problem with high interrupt and memcpy usage.
> > 
> > Would it be possible to use the IR Dual-Buffer mode for packet reception,  
> > keeping the first buffer length at 8 bytes (for the header) and 
> > leaving the second buffer for payload. 
> 
> Yes, that is possible.
> 
> > This would strip out all empty packets for us an mean that the memcpy in 
> > frame_put_packet was no longer necessary.
> 
> The frame_put_packet is not simply a memcpy; it also puts the block in
> the proper place in the DV frame. Without it, if a packet is dropped,
> then all subsequent packets in the frame are misaligned. I guess that's
> not too big of a deal because the user space memory is divided up into
> virtual frame-sized chunks anyway. Also, decoders rely upon these DIF
> identifiers as well instead of just ordinal position of blocks. DMA
> could then write straight into user mem, which could be mmap-ed. I'll
> give it a shot.
> 

Great.
As a small asside, I added some code to monitor the time between 'start of 
frame' packets being received.  With the current code (one interrupt per 
iso packet) I am geting ~106 jiffies between blocks of 25 frames (this 
should be 100 for PAL).
I have added an easy patch to the code to allow a compile time 
configurable irq rate, and when I use this I get the required 25 frames 
per second (the data is still garbled, but my system is spending much less 
time processing the irq's now).

Who should I send this patch to?



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



