From: Ben Collins <bcollins@debian.org>
Subject: Re: IRQ rate for DV
Message-ID: <20021024161254.GO25518@phunnypharm.org>
References: <20021024153902.GN25518@phunnypharm.org> <Pine.LNX.4.44.0210241649260.1740-100000@jeckle.adv>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0210241649260.1740-100000@jeckle.adv>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 09:14:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Oct 24, 2002 at 04:53:53PM +0100, Matthew Spencer wrote:
> 
> Hi Ben,
> Thanks for the reply,
> Our current system does share the IRQ for the PCI devices (only one other 
> device on the irq line at present).  This wont be  the case when we move 
> on from the development platform, but the project  wont get to that point 
> unless I can prove the architecture is capable of handling the amount of 
> data.
> 
> My major worry at the moment tho is that there are ~400 interupts per 
> frame.  Is this the way it has to be, or have I not configured the OHCI/DV 
> drivers properly?

Not sure. I had thought that DV was supposed to use the buffer-fill
interrupt instead of the per-packet interrupt. I don't think 400
interrupts per frame is reasonable. That's ~12000 a second, right? (we
are talking about video frames, right?)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



