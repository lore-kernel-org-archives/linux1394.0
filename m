Subject: Re: IRQ rate for DV
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.44.0210251038320.1740-100000@jeckle.adv>
References: <Pine.LNX.4.44.0210251038320.1740-100000@jeckle.adv>
Message-Id: <1035557347.2102.12.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 07:57:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-10-25 at 06:05, Matthew Spencer wrote:
> On 24 Oct 2002, Dan Dennedy wrote:
> 
> Is there not a simple solution to the problem?  Currently the ir DMA 

The simple solution is for me to get paid so I can work on it more full
time ;-)

> context always has the interrupt bits set for each INPUT_LAST descriptor.  
> Could we not set this to zero, and only enable it for every n'th 
> descriptor (where n<(max descriptors/2) to make sure that we dont lose 
> data) and have the interrupt code in the driver process n contexts at a 
> time?

This is the approach I am taking in my working copy except the interrupt
receive tasklet loops over all descriptors checking xferStatus and
reseting it after processing. You meant descriptor above, not context,
right?
 
> I've probably missed the point here, but I will give it a go.
> 
> By the way, I'm not sure that scatter/gather DMA would be any use for us 
> in our embedded system.
> 
I dunno about that issue. I was using it to achieve a higher number of
packets in the internal buffer.






