From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: IRQ rate for DV
In-Reply-To: <1035557347.2102.12.camel@kino.dennedy.org>
Message-ID: <Pine.LNX.4.44.0210251607370.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 08:09:03 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 25 Oct 2002, Dan Dennedy wrote:

> On Fri, 2002-10-25 at 06:05, Matthew Spencer wrote:
> > On 24 Oct 2002, Dan Dennedy wrote:
> > 
> > Is there not a simple solution to the problem?  Currently the ir DMA 
> 
> The simple solution is for me to get paid so I can work on it more full
> time ;-)

I am working full time on this (along with other projects) so if you need 
any help just let me know!

> 
> > context always has the interrupt bits set for each INPUT_LAST descriptor.  
> > Could we not set this to zero, and only enable it for every n'th 
> > descriptor (where n<(max descriptors/2) to make sure that we dont lose 
> > data) and have the interrupt code in the driver process n contexts at a 
> > time?
> 
> This is the approach I am taking in my working copy except the interrupt
> receive tasklet loops over all descriptors checking xferStatus and
> reseting it after processing. You meant descriptor above, not context,
> right?

Sorry, I meant descriptor.

>  
> > I've probably missed the point here, but I will give it a go.
> > 
> > By the way, I'm not sure that scatter/gather DMA would be any use for us 
> > in our embedded system.
> > 
> I dunno about that issue. I was using it to achieve a higher number of
> packets in the internal buffer.
> 




*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



