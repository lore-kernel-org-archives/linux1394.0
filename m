Message-ID: <47585204.2040002@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 20:48:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bandwidth (de-)allocation in driver ?
References: <20071206112820.GA15057@ingate.macqel>	
	<1196960109.28500.18.camel@pisces.mit.edu>	
	<475841BB.3040201@s5r6.in-berlin.de>
	<1196968331.18606.23.camel@aries.csail.mit.edu>
In-Reply-To: <1196968331.18606.23.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

David Moore wrote:
> On Thu, 2007-12-06 at 19:38 +0100, Stefan Richter wrote:
>> There is nowhere a rule that the same
>> process which allocated an isochronous resource is also the one which
>> will/ has to de-allocate it.  But it is of course by far the most common
>> case and could therefore be supported by a dedicated API.
> 
> Yes, I should have been more clear:  We should allow both cases with the
> API.  We can just provide a flag for the app to indicate whether
> automatic de-allocation should be attempted for this particular
> allocation.

If the app really doesn't want the automatic deallocation, it could do
it the plain way by accessing the IRM registers on its own.  (Of course
if this option adds just a few more lines of kernel code and a simple
harmless flag in the ABI, then do as you propose.)

> By the way, on Mac OS X, the way it handles automatic de-allocation is
> that if your app dies while still holding a context, the kernel just
> generates a bus reset.  We could do the same thing, or we could
> explicitly de-allocate when the app shuts down.

I was in strong opposition of a bus reset in the past.  However I am
beginning to wonder what's really the better way.  De-allocation of
isochronous resources has to be done carefully; as mentioned, it must
not be performed if a previous re-allocation was unsuccessful.

OTOH, if the kernel automatically re-allocates, it should be possible to
correctly track missed or unsuccessful re-allocation.
-- 
Stefan Richter
-=====-=-=== ==-- --==-
http://arcgraph.de/sr/



