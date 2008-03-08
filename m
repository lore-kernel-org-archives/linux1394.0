Subject: Re: Race between fw_send_request and fw_flush_transactions?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47D2D4B0.60906@s5r6.in-berlin.de>
References: <200803080239.20048.jwilson@redhat.com>
	<47D2A309.1080105@s5r6.in-berlin.de>
	<1204995621.15471.13.camel@pisces.mit.edu>
	<47D2D4B0.60906@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 13:54:57 -0500
Message-Id: <1205002497.15471.25.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2008-03-08 at 19:02 +0100, Stefan Richter wrote:
> David Moore wrote:
> > In addition, it would be very nice to set a different value for the
> > timer per-transaction, set by user-space.  In some cases, you know you
> > are going to send a request that will take a long time for a response.
> 
> I'm under the impression that you have some actual, specific use cases 
> in mind.  Doesn't writing into the local node's SPLIT_TIMEOUT register 
> solve these use cases?
> 

The case I'm thinking of are some IIDC cameras where issuing the "reset"
command often takes 3-4 seconds before we get the response since the
hardware is slow.

Since it's only a single command, it would be really handy if only that
transaction had a different timeout.  Playing with SPLIT_TIMEOUT seems
like a bad idea since if multiple applications started playing with that
on the same host, you would get unexpected results.  And the user might
not have permission to modify the local node.

> > I would also argue that there should be a separate error code other than
> > RCODE_CANCELLED for a split transaction timeout, just so there is no
> > ambiguity about what happened.
> 
> RCODE_CANCELLED only happens when (the fw-core believes that) no 
> response came in before split transaction timeout, or if an outbound 
> response packet wasn't sent before timeout (as per OHCI 1.1 clause 
> 7.1.5.3.3; it seems to me that the stack doesn't use this feature).
> 

Okay, fair enough.  I had thought there was an ioctl for "cancel
transaction" which would result in RCODE_CANCELLED but I guess there's
not.  Should there be?

-David




