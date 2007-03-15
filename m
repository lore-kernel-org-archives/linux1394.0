Message-ID: <45F97D0E.3030305@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 18:06:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: video1394 timestamp problem
References: <20070315101452.GA13594@ingate.macqel.be>	
	<45F926BB.5030109@joow.be>
	<20070315115932.GA16955@ingate.macqel.be>	
	<45F94A3D.7000304@s5r6.in-berlin.de>	
	<20070315144712.GA22130@ingate.macqel.be>	
	<45F97381.2070508@s5r6.in-berlin.de>
	<1173977299.15642.6.camel@aries.csail.mit.edu>
In-Reply-To: <1173977299.15642.6.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>, Pieter Palmers <pieterp@joow.be>

David Moore wrote:
> At the moment video1394 discards the cycle time,

Even if the VIDEO1394_INCLUDE_ISO_HEADERS flag is set? This enables the
isochHeader bit in the IR DMA ContextControl if I'm not mistaken.
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



