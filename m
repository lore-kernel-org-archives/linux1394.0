From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: IRQ rate for DV
In-Reply-To: <1035494085.734.61.camel@kino.dennedy.org>
Message-ID: <Pine.LNX.4.44.0210251038320.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 03:03:03 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 24 Oct 2002, Dan Dennedy wrote:

> On Thu, 2002-10-24 at 12:12, Ben Collins wrote:
> > 
> > Not sure. I had thought that DV was supposed to use the buffer-fill
> > interrupt instead of the per-packet interrupt. I don't think 400
> > interrupts per frame is reasonable. That's ~12000 a second, right? (we
> > are talking about video frames, right?)
> > 
> Matthew has not indicated if he is using raw1394, video1394, or dv1394.
> I believe raw1394 uses buffer-fill mode, but I don't know the details,
> and it must be getting an interrupt with each packet because libraw1394
> is making a callback for each individual packet. Meanwhile, plenty of
> users have been capturing with raw1394 for a long time with no
> issues--usually, they are the ones you never hear from, but
> occassionally you read their comments on slashdot :-/
> 
> I know video1394 does use buffer fill mode with the ability to work with
> many packets per buffer. It gets nasty because you then have to deal
> with packet split across buffers because you never know when an empty
> packet arrives. libdv comes with a utility called dvconnect that uses
> video1394 for capture. It ought to generate far fewer interrups.
> 
> dv1394 uses packet-per-buffer, but there is the option whether to
> receive an interrupt, and this is what I have been toying with lately as
> well as dma scatter/gather and dbc continuity check.
> 

I am currently using dv1394.

Is there not a simple solution to the problem?  Currently the ir DMA 
context always has the interrupt bits set for each INPUT_LAST descriptor.  
Could we not set this to zero, and only enable it for every n'th 
descriptor (where n<(max descriptors/2) to make sure that we dont lose 
data) and have the interrupt code in the driver process n contexts at a 
time?

I've probably missed the point here, but I will give it a go.

By the way, I'm not sure that scatter/gather DMA would be any use for us 
in our embedded system.

Regards,
Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



