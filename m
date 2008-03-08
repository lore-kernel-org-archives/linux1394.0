From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Race between fw_send_request and fw_flush_transactions?
Date: Sat, 8 Mar 2008 12:19:20 -0500
References: <200803080239.20048.jwilson@redhat.com>
	<47D2A309.1080105@s5r6.in-berlin.de>
In-Reply-To: <47D2A309.1080105@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803081219.20961.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday 08 March 2008 09:30:33 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > I finally found that almost every time read_rom() tried to read rom[0]
> > (via fw_send_request()), I'd wind up failing with an RCODE_CANCELLED,
> > which is coming from fw_flush_transactions().
>
> Did you check that it isn't any of the other places which set
> RCODE_CANCELLED?

Yep, I tossed some extra debug output in the places that set RCODE_CANCELLED, 
and every one of 'em has been from fw_flush_transactions().

> Also, could you check with a bus analyzer what's going on on the cable?

Will have to wait 'til Monday for a bus analyzer, didn't haul the PCILynx card 
home this weekend. I think I ought to see if I can get ahold of a pcmcia 
PCILynx card... Could use it in both my thinkpad and my powerbook...

> Anyway, regardless what is really causing your read_rom failures, the
> mod_timer call is buggy in several regards.  Neither large timeouts nor
> small timeouts are handled correctly.
>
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
> Also note:  In order to handle large transaction timeouts without
> detrimental effect on the rest of the kernel, we must not block on this
> timeout in the context of the globally shared workqueue, like we
> currently do.

Okay, good, so I'm not crazy, there are indeed some real issues to tackle 
here. :)

Will do some more reading in the specs on SPLIT_TIMEOUT and see if I can't 
figure out anything else via trial and error in the code... But first, a trip 
to the hardware store and a bit of home improvement work...

-- 
Jarod Wilson
jwilson@redhat.com



