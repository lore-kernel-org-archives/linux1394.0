From: Ben Collins <bcollins@debian.org>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
Message-ID: <20021020160401.GF696@phunnypharm.org>
References: <E1839rI-0003q9-00@zachery.phunnypharm.org> <m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 09:05:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

> Nice job, it's good to see some cleanup going on.  It doesn't compile
> though:
> 
> +	static quadlet_t data = ntohl(SBP2_AGENT_RESET_DATA)
> 
> ... missing semicolon.  Why is it static btw?  We only need this
> variable when sending resets, no need to have the mem allocated all
> the time.  Also, I think we should use cpu_to_be32() instead of
> ntohl() - ntohl() is ethernet specific, even though it does the same.

Good point. The reason I had it static is so it only had to be assigned
once. I wish there was a way to send a virtual pointer.

> Further cleanup suggestions:
> 
>  - kill off the sbp2_max_outstanding_cmds module option entirely, now
>    the pool is gone.

What we should set can_queue to now then? I've set it to the default of
1, aswell as commands per lun. Seems to be what the usb driver does
aswell.

Can anyone think of a better default?

>  - alloc_hpsb_packet() and free_hpsb_packet() should be
>    hpsb_alloc_packet() and hpsb_free_packet().

That always plucked my nerves too. Moot, though, since my soon to be
proposed abstraction will remove every bit of packet allocation/freeing
from the drivers, to the lowlevel. Too much duplicated packet cleanup is
in the highlevel drivers. They should only be marking when they are done
with a transaction (using some sort of transaction handle) and letting
the lowlevel do garbage collection.

In fact, I'd wager that we can hide the entire packet struct from
everything but ieee1394.o, but ohci1394 and pcilynx may prove me wrong
on that. At the very least, sbp2, dv1394, eth1394, et al, should not
know what a packet is.

>  - kill the packet->header pointer and rename header_data to header.
> 
>  - get rid of packet->data_be... it's always 1

I'll add these to the TODO. Anyone else with notes, can add it to the
TODO aswell.

> On another note, the hpsb_make_readpacket() shouldn't allocate a 4
> byte data buffer for quadlet reads, similarly for
> hpsb_make_writepacket().

Good point. I need to fix that.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



