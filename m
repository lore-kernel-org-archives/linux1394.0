Message-ID: <47586723.4090204@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 22:18:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bandwidth (de-)allocation in driver ?
References: <20071206112820.GA15057@ingate.macqel>	
	<1196960109.28500.18.camel@pisces.mit.edu>	
	<475841BB.3040201@s5r6.in-berlin.de>	
	<1196968331.18606.23.camel@aries.csail.mit.edu>	
	<47585204.2040002@s5r6.in-berlin.de>	
	<1196972365.19630.2.camel@aries.csail.mit.edu>	
	<47585BF2.9060608@s5r6.in-berlin.de>
	<47585D1A.8080306@s5r6.in-berlin.de>
	<1196975140.19630.5.camel@aries.csail.mit.edu>
In-Reply-To: <1196975140.19630.5.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

David Moore wrote:
> On Thu, 2007-12-06 at 21:35 +0100, Stefan Richter wrote:
>> We are allowed to stream to channels or listen to channels via /dev/fw1.
>> Shouldn't we then also be allowed to do transactions to IRM/BM registers
>> via /dev/fw1?
> 
> Yes.  I think that requires new ioctls though right?

I think it requires some checks in the driver.  (If a transaction to the
IRM's/BM's/local node ID is attempted, check request code and address
range, let it through if it's a white-listed request.)  Perhaps a tweak
to libraw1394's juju backend is needed too.

And the BM's node ID is not yet tracked by the driver, AFAIR.
-- 
Stefan Richter
-=====-=-=== ==-- --==-
http://arcgraph.de/sr/



