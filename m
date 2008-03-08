Message-ID: <47D2AF3D.7060501@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 16:22:37 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>
	<47D2A309.1080105@s5r6.in-berlin.de>
In-Reply-To: <47D2A309.1080105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> 2.)  We should not start the timer at some arbitrary point in time. 
> Rather we need to get as close as possible to the time from when the 
> packet was actually submitted to the bus.  The only appropriate way to 
> do this is to base expiry of a request on the time _after_ it was handed 
> over to the AT DMA context.

I got it almost as wrong as the driver code.  1394a clause 8.3.2.2.6 
says:  For a requester the time-out period commences when an ack_pending 
is received in response to a request subaction.

This clause also has a "should" requirement on not re-using a tlabel 
before twice the split timeout.  I think this is not even implemented in 
the old drivers.

Ah, and tlabels:  fw-core allocates tlabels simplistically per card 
instead of per node, thus potentially producing more RCODE_SEND_ERRORs 
on a bus with several busy responders than necessary.
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/



