From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: IRQ rate for DV
Message-ID: <20021025152420.B14540@morpheus>
References: <Pine.LNX.4.44.0210251559420.1740-100000@jeckle.adv> <Pine.LNX.4.44.0210251655371.1740-100000@jeckle.adv>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0210251655371.1740-100000@jeckle.adv>; from mxs@adv.sonybpe.com on Fri, Oct 25, 2002 at 04:59:09PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 12:25:08 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Matthew Spencer (mxs@adv.sonybpe.com) wrote:
> Just a quick note before I'm off for the weekend, I've now managed to get 
> full rate DV out (using the simple patch to reduce the IQ rate).  It 
> seemed that issuing the command:
>   cat /dev/dv > dump.dv
> was the source of the problem as it only uses a 1k input buffer.  This 
> ment that the read function in the driver was bing called ~140 times per 
> frame which our system was unable to cope with.
> Simple solution was to write a read/write function that has a buffer the 
> same size as our required DV frame and all worked ok.

Sounds good.

DV transmission has never been affected by the IRQ rate thing; it is
always 2 interrupts per frame. Reception was the problem.

Hopefully by Monday we will have rawiso in place...

Dan



