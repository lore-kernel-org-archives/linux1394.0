Subject: Re: IRQ rate for DV
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021025152121.A14540@morpheus>
References: <Pine.LNX.4.44.0210251312020.1740-100000@jeckle.adv>
	<1035557096.2102.7.camel@kino.dennedy.org>  <20021025152121.A14540@morpheus>
Message-Id: <1035576032.2102.256.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 13:08:05 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Matthew Spencer <mxs@adv.sonybpe.com>, Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-10-25 at 15:21, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > > Would it be possible to use the IR Dual-Buffer mode for packet reception,  
> > > keeping the first buffer length at 8 bytes (for the header) and 
> > > leaving the second buffer for payload. 
> > 
> > Yes, that is possible.
> 
> Yes, you can do it that way - but not zero copy. You can't predict
> ahead of time which packets will contain DV data and which packets
> will be empty, so you can't write a DMA program that will capture a DV
> stream contiguously. You still have to copy the packets once.
> 
It is my understanding, from the OHCI spec, that in packet-per-buffer, a
new packet automatically makes DMA skip down to the next block of
descriptors where input_last marks the end of a block. In that case, you
could make add an input_more before the input_last to direct the 2
quadlets of cip header to a separate buffer. On an empty packet, nothing
is written to the address in the input_last, and it continues to the
next input_more for the next packet. 

Aha, there it is! the address in input_last is deterministic in the way
it points to addresses in the data buffer. So, when a non-deterministic
empty packet arrives, it skips to the next descriptor block, and you
have data gaps in the buffer that user space must deal with.





