Subject: Re: [Linux1394-cvslog] rev 623 - trunk
References: <E1839rI-0003q9-00@zachery.phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <E1839rI-0003q9-00@zachery.phunnypharm.org>
Message-ID: <m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 08:43:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bencollins@linux1394.org
Cc: linux1394-devel@lists.sourceforge.net

SVN User <bencollins@linux1394.org> writes:

> Author: bencollins
> Date: 2002-10-20 02:46:43 -0400 (Sun, 20 Oct 2002)
> New Revision: 623
> 
> Modified:
>    trunk/TODO
>    trunk/ieee1394_core.c
>    trunk/ieee1394_transactions.c
>    trunk/ieee1394_transactions.h
>    trunk/sbp2.c
>    trunk/sbp2.h
> Log:
> Last two fill_* functions are now static to ieee1394_transactions.c.
> 
> This was somewhat of a major change to sbp2. No longer is there a packet
> pool. I suspect that since we allocate packets out of a kmemcache anyway,
> this wont be a performance hit. It seems faster for me anyway.
 
Nice job, it's good to see some cleanup going on.  It doesn't compile
though:

+	static quadlet_t data = ntohl(SBP2_AGENT_RESET_DATA)

... missing semicolon.  Why is it static btw?  We only need this
variable when sending resets, no need to have the mem allocated all
the time.  Also, I think we should use cpu_to_be32() instead of
ntohl() - ntohl() is ethernet specific, even though it does the same.

Further cleanup suggestions:

 - kill off the sbp2_max_outstanding_cmds module option entirely, now
   the pool is gone.

 - alloc_hpsb_packet() and free_hpsb_packet() should be
   hpsb_alloc_packet() and hpsb_free_packet().

 - kill the packet->header pointer and rename header_data to header.

 - get rid of packet->data_be... it's always 1

On another note, the hpsb_make_readpacket() shouldn't allocate a 4
byte data buffer for quadlet reads, similarly for
hpsb_make_writepacket().

Kristian




