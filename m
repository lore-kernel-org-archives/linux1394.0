Message-ID: <4444C556.2040709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de> <44395E36.3070501@s5r6.in-berlin.de> <20060418090323.GG5346@conscoop.ottawa.on.ca>
In-Reply-To: <20060418090323.GG5346@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 18 03:56:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> I've been using
> scpa020a: PCILynx Functional Specification.  Google finds:
> http://www.nalanda.nitc.ac.in/industry/appnotes/Texas/analog/scpa020a.pdf
> 
> There's also Initialization and Programming of the PCILynx Device:
> http://focus.ti.com/lit/an/slla023/slla023.pdf
> but I don't think I've ever used it :)

Thanks a lot. At first glance, chapter E.1 of scpa020a somehow looks
like PCILynx can be programmed to do physical DMA. (And unified
transactions along with it.) But I may be mistaken; I haven't yet
started to really study this spec...
-- 
Stefan Richter
-=====-=-==- -=-- =--=-
http://arcgraph.de/sr/



