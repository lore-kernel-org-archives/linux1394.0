From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: IRQ rate for DV
Message-ID: <20021025152121.A14540@morpheus>
References: <Pine.LNX.4.44.0210251312020.1740-100000@jeckle.adv> <1035557096.2102.7.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035557096.2102.7.camel@kino.dennedy.org>; from dan@dennedy.org on Fri, Oct 25, 2002 at 10:44:56AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 12:22:11 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Matthew Spencer <mxs@adv.sonybpe.com>, Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> > Would it be possible to use the IR Dual-Buffer mode for packet reception,  
> > keeping the first buffer length at 8 bytes (for the header) and 
> > leaving the second buffer for payload. 
> 
> Yes, that is possible.

Yes, you can do it that way - but not zero copy. You can't predict
ahead of time which packets will contain DV data and which packets
will be empty, so you can't write a DMA program that will capture a DV
stream contiguously. You still have to copy the packets once.

Dan



