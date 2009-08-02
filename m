Message-ID: <4A756310.3050300@s5r6.in-berlin.de>
Date: Sun, 02 Aug 2009 11:57:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <200908020410.n724Au6D013278@mercury.physics.adelaide.edu.au>
In-Reply-To: <200908020410.n724Au6D013278@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
>> These logs show another, unrelated issue:  FFADO cannot increase the
>> SPLIT TIMEOUT register of the local node.
> 
> What's this used for?  Is it something we ought to implement?

It controls how long the ieee1394 transaction layer is waiting for a 
response before it considers a transaction to be timed out.  A number of 
audio devices (also a few IIDC cameras) respond to certain control 
requests only after a considerable delay.  If SPLIT TIMEOUT on the local 
node isn't increased, it counts those transactions as failed, and later 
logs an "unsolicited response" when the late response comes in. 
Therefore one of the first things that FFADO does is to increase the 
timeout.

> I'd be happy
> to do so if you think it's important.  I'll take a look through the standard
> and see if I can find out what it's meant to do.  If you happen to have the
> reference handy feel free to drop me a line since it might be quicker than
> crawling through the entire document. :-)

1394-2008 clause 8.3.2.2.6, furthermore clauses 7.2.1, 7.3.2, 8.3.1.2.

We need to (a) expose it as a readable and writable CSR, (b) let 
fw-ohci's AT-Req handler pass the request sent timestamp up to fw-core, 
(c) rewrite fw-core's transaction timeout timer to base the timeout on 
this timestamp and on the variable split timeout.

I already have some thoughts about it all, just didn't take the time to 
actually implement it yet.  Perhaps I'll have a little spare time in 
August, September.

The ieee1394 driver implements (a) and half of (c) --- it doesn't use 
the accurate AT-Req event's time to start the time.  [The firewire-core 
always only uses the default 100ms as SPLIT TIMEOUT, it measures the 
timeout from when it submits the request packet to the send queue rather 
than from it was actually sent, and the timeout is arbitrarily increased 
when several requests are sent together.]

In the long run we should also look into propagation of SPLIT TIMEOUT 
register contents to all nodes by the bus manager code, but I'm not sure 
yet whether it's worth the trouble, how to do this effectively, and how 
strictly to the spec it should be done.

>> furthermore audio streaming does not work with them yet.
> 
> That's due mainly to the lack of support for iso data transmission, isn't
> it?  I think iso receive works (which is fine for camcorder capture, but
> of course only allows data to be received from an audio device).

Both IR and IT are implemented.  IT is only marginally tested though. 
The issue is already with IR though; FFADO's IR context has been seen to 
stop very shortly after it was started.

(I want to look into this too but so far I haven't even set up a test 
environment yet.)
-- 
Stefan Richter
-=====-==--= =--- ---=-
http://arcgraph.de/sr/



