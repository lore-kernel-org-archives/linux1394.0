Subject: Re: Race between fw_send_request and fw_flush_transactions?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47D2A309.1080105@s5r6.in-berlin.de>
References: <200803080239.20048.jwilson@redhat.com>
	<47D2A309.1080105@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 12:00:21 -0500
Message-Id: <1204995621.15471.13.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2008-03-08 at 15:30 +0100, Stefan Richter wrote:
> 1.)  The fixed expiry of requests of 100ms is wrong.  We need to respect 
> what the SPLIT_TIMEOUT register says, and there only the default 
> transaction timeout is 100ms; it can be set to values up to 8 seconds.
> 
> 2.)  We should not start the timer at some arbitrary point in time. 
> Rather we need to get as close as possible to the time from when the 
> packet was actually submitted to the bus.  The only appropriate way to 
> do this is to base expiry of a request on the time _after_ it was handed 
> over to the AT DMA context.
> 

In addition, it would be very nice to set a different value for the
timer per-transaction, set by user-space.  In some cases, you know you
are going to send a request that will take a long time for a response.

I would also argue that there should be a separate error code other than
RCODE_CANCELLED for a split transaction timeout, just so there is no
ambiguity about what happened.

-David




