Message-ID: <47D2D4B0.60906@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 19:02:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>	<47D2A309.1080105@s5r6.in-berlin.de>
	<1204995621.15471.13.camel@pisces.mit.edu>
In-Reply-To: <1204995621.15471.13.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> In addition, it would be very nice to set a different value for the
> timer per-transaction, set by user-space.  In some cases, you know you
> are going to send a request that will take a long time for a response.

I'm under the impression that you have some actual, specific use cases 
in mind.  Doesn't writing into the local node's SPLIT_TIMEOUT register 
solve these use cases?

(Assumed that we start to properly support this register, like ieee1394 
does.  Plus, the bus manager code should synchronize this register 
across all nodes.  The spec doesn't go into detail though how the bus 
manager should accomplish this.  So there may remain some surprises.)

> I would also argue that there should be a separate error code other than
> RCODE_CANCELLED for a split transaction timeout, just so there is no
> ambiguity about what happened.

RCODE_CANCELLED only happens when (the fw-core believes that) no 
response came in before split transaction timeout, or if an outbound 
response packet wasn't sent before timeout (as per OHCI 1.1 clause 
7.1.5.3.3; it seems to me that the stack doesn't use this feature).

Hence RCODE_CANCELLED directly translates to split transaction timeout.

(In the special case of card shutdown, all pending transactions are 
forcibly timed out before the regular timeout, also with 
RCODE_CANCELLED.  But this special case shouldn't matter to applications.)
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/



