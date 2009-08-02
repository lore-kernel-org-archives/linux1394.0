From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908021058.n72AwS6q014165@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Sun, 2 Aug 2009 20:28:28 +0930 (CST)
In-Reply-To: <4A756310.3050300@s5r6.in-berlin.de> from "Stefan Richter" at Aug
	02, 2009 11:57:36 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Stefan

> Jonathan Woithe wrote:
> >> These logs show another, unrelated issue:  FFADO cannot increase the
> >> SPLIT TIMEOUT register of the local node.
> > 
> > What's this used for?  Is it something we ought to implement?
> 
> It controls how long the ieee1394 transaction layer is waiting for a
> response before it considers a transaction to be timed out. ... Therefore
> one of the first things that FFADO does is to increase the timeout.

Ah, I think I mis-read your previous message.  FFADO *tries* to increase the
split-timeout but fails in this particular case.  I interpreted this slightly
differently.  Sorry about that.

> 1394-2008 clause 8.3.2.2.6, furthermore clauses 7.2.1, 7.3.2, 8.3.1.2.

Thanks.

> We need to (a) expose it as a readable and writable CSR, (b) let 
> fw-ohci's AT-Req handler pass the request sent timestamp up to fw-core, 
> (c) rewrite fw-core's transaction timeout timer to base the timeout on 
> this timestamp and on the variable split timeout.

So this is more a case of the new stack not implementing any of this which
then impacts negatively on FFADO which really needs *some* degree of support
in this area.  Got it.

> In the long run we should also look into propagation of SPLIT TIMEOUT 
> register contents to all nodes by the bus manager code, but I'm not sure 
> yet whether it's worth the trouble, how to do this effectively, and how 
> strictly to the spec it should be done.

I guess time will tell whether it's a practical requirement or not.

Regards
  jonathan



