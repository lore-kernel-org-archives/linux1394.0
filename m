Subject: Re: bandwidth (de-)allocation in driver ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47585D1A.8080306@s5r6.in-berlin.de>
References: <20071206112820.GA15057@ingate.macqel>
	<1196960109.28500.18.camel@pisces.mit.edu>
	<475841BB.3040201@s5r6.in-berlin.de>
	<1196968331.18606.23.camel@aries.csail.mit.edu>
	<47585204.2040002@s5r6.in-berlin.de>
	<1196972365.19630.2.camel@aries.csail.mit.edu>
	<47585BF2.9060608@s5r6.in-berlin.de>
	<47585D1A.8080306@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 16:05:40 -0500
Message-Id: <1196975140.19630.5.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

On Thu, 2007-12-06 at 21:35 +0100, Stefan Richter wrote:
> Stefan Richter wrote:
> > David Moore wrote:
> >> We want to allow IRM allocation by the user on behalf of /dev/fw1
> >> even if /dev/fw0 can only be opened by root.
> > 
> > You are right.  --- Hmm, wait a minute, what about other bus manager
> > registers, notably the topology map?  :-(
> 
> We are allowed to stream to channels or listen to channels via /dev/fw1.
> Shouldn't we then also be allowed to do transactions to IRM/BM registers
> via /dev/fw1?

Yes.  I think that requires new ioctls though right?

-David




