Subject: Re: cat /dev/dv1394 > pippo.dv --> kernel 2.4.19 crash
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1034290313.19067.6.camel@kino.dennedy.org>
References: <3DA5FE2B.50708@xmerlin.org> 
	<1034290313.19067.6.camel@kino.dennedy.org>
Message-Id: <1034481181.25481.21.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 12 21:01:05 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@dcine.com>
Cc: Christian Zoffoli <czoffoli@xmerlin.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2002-10-10 at 18:51, Dan Dennedy wrote:
> On Thu, 2002-10-10 at 18:24, Christian Zoffoli wrote:
> > 
> > On another machine the same operation works fine but I have some ruined 
> > frames (some old block in the newer frame), the same problem when I try 
> > to acquire the stream from my code.
> 
> This can occur due to dropped iso packets. Each packet is put into
> proper place in the DV frame based upon DIF sequence identifiers. If a
> packet is dropped then a previous frame's DIF block will be there. This
> ensures a consistent number of bytes per frame as well as helping to
> prevent sending invalid DV data thru a DV decoder like libdv. Dropped
> iso packets can occur due to latency. A typical cause is that if you are
> capturing to an IDE drive you do not have DMA enabled for the drive.

I just noticed in some video recently captured through dv1394 an
alarming number of bad frames with misplaced blocks. I have not seen
this many problems before as I normally capture with raw1394, and I
don't recall seeing an issue with old versions of dv1394. I believe this
is a bug in dv1394, and I suspect if this surfaced when irq interrupt
handling changed. I'll investigate. I also need to capture this same
footage using raw1394 to rule any tape medium issues.






