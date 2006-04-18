From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
Message-ID: <20060418090323.GG5346@conscoop.ottawa.on.ca>
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de> <44395E36.3070501@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <44395E36.3070501@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 18 02:06:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 09, 2006 at 09:19:18PM +0200, Stefan Richter wrote:

> I plan to put a series of patches together wich moves sbp2's status FIFO 
> back into an area suitable for unified transactions --- on OHCI hosts at 
> least. Is PCILynx able to complete incoming write requests as unified 
> transactions?

I don't remember :)

> Or more generally spoken, is there somewhere programming 
> information available for PCILynx? I found only a datasheet with 
> hardware information.

I can't find it on TI's site anymore, but I've been using
scpa020a: PCILynx Functional Specification.  Google finds:
http://www.nalanda.nitc.ac.in/industry/appnotes/Texas/analog/scpa020a.pdf

There's also Initialization and Programming of the PCILynx Device:
http://focus.ti.com/lit/an/slla023/slla023.pdf
but I don't think I've ever used it :)

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-==- -=-- -=--=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by xPML, a groundbreaking scripting language
> that extends applications into web and mobile media. Attend the live webcast
> and join the prime developer group breaking into this new coding territory!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=110944&bid=241720&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



