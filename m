Message-ID: <47D2A309.1080105@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 15:30:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>
In-Reply-To: <200803080239.20048.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> I finally found that almost every time read_rom() tried to read rom[0] (via 
> fw_send_request()), I'd wind up failing with an RCODE_CANCELLED, which is 
> coming from fw_flush_transactions().

Did you check that it isn't any of the other places which set 
RCODE_CANCELLED?

Also, could you check with a bus analyzer what's going on on the cable?

Anyway, regardless what is really causing your read_rom failures, the 
mod_timer call is buggy in several regards.  Neither large timeouts nor 
small timeouts are handled correctly.

1.)  The fixed expiry of requests of 100ms is wrong.  We need to respect 
what the SPLIT_TIMEOUT register says, and there only the default 
transaction timeout is 100ms; it can be set to values up to 8 seconds.

2.)  We should not start the timer at some arbitrary point in time. 
Rather we need to get as close as possible to the time from when the 
packet was actually submitted to the bus.  The only appropriate way to 
do this is to base expiry of a request on the time _after_ it was handed 
over to the AT DMA context.

Also note:  In order to handle large transaction timeouts without 
detrimental effect on the rest of the kernel, we must not block on this 
timeout in the context of the globally shared workqueue, like we 
currently do.
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/



