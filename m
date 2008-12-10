From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200812102244.mBAMi66h021835@turbo.physics.adelaide.edu.au>
Subject: Re: Iterating the FFADO iso handlers on Juju
Date: Thu, 11 Dec 2008 09:14:06 +1030 (CST)
In-Reply-To: <mailman.289918.1228948683.15241.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Dec 10,
	2008 10:38:03 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: ffado-devel@lists.sf.net, Jonathan Woithe <jwoithe@localhost>

When presumedly running FFADO under juju you reported:

> Pieter: I now get tons of
> 
> 08953618222: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>  discrepancy
> 08953618237: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4810, 68100
> 00, 89900D1, 8AEBA6F, 693A0D1, 3, 4, 3, 105824465
> 08953618255: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8086 
> 08953618273: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>  discrepancy
> 08953618287: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4811, 68110
> 00, 89910D1, 8AEC33C, 693A0D1, 3, 4, 3, 105827537
> 08953618304: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8087 
> 08953618326: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>  discrepancy
> 08953618340: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4812, 68120
> 00, 89920D1, 8AEC83A, 693A0D1, 3, 4, 3, 105830609
> 08953618358: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8088 
> 
> Could that be due to the low split timeout or is it more likely
> indicating erroneous data in the callback?

For what it's worth I've been working with some users who are reporting
these exact same "reconstructed CTR counter" messages while running under
the old stack.  Therefore it may not be a juju-specific thing.  In the case
of said users there may be a system configuration issue complicating matters
- we're still working that through.  I just put this out there in case it
helps in some way.

Regards
  jonathan



