Date: Sun, 24 Jul 2011 11:32:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC] Moved bus_reset_tasklet into a workqueue. Doing so
	code in bus_reset_work may now sleep.
Message-ID: <20110724113211.48febe86@stein>
In-Reply-To: <4E2BC227.8080403@gatzka.org>
References: <4E2B33C5.2080001@gatzka.org> <20110724000239.62f4ac61@stein>
	<4E2BC227.8080403@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Jul 24 Stephan Gatzka wrote:
> >> @@ -856,7 +857,7 @@ static __le32 *handle_ar_packet(struct ar_context
> >> *ctx, __le32 *buffer)
> >>    	 *
> >>    	 * Alas some chips sometimes emit bus reset packets with a
> >>    	 * wrong generation.  We set the correct generation for these
> >> -	 * at a slightly incorrect time (in bus_reset_tasklet).
> >> +	 * at a slightly incorrect time (in bus_reset_work).
> >>    	 */
> >>    	if (evt == OHCI1394_evt_bus_reset) {
> >>    		if (!(ohci->quirks&  QUIRK_RESET_PACKET))
> >
> > I'm wondering about that.  This quirk handling is subject to race
> > conditions as it is, and deferring it to a workqueue job is going to make
> > that worse.  However, I suppose it won't do too much harm to have the AR
> > generation updated yet another tiny bit later.
> 
> Hm, this code is inside
> static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
> I would say that this code is only called from the context_tasklet. I 
> only changed the comment.

Sure; I wasn't really commenting on handle_ar_packet, just musing about
what is going to happen with the QUIRK_RESET_PACKET workaround when it is
no longer subject to AR tasklet + selfIDcomplete tasklet interaction but
to AR tasklet + selfIDcomplete worklet interaction.

If other nodes are quickly sending many requests to us right after
selfIDcomplete, the AR tasklet might preempt the selfIDcomplete worklet
many times before the latter gets to update the generation in the AR-req
queue.  However, I hope the set of conditions that can lead to that is
unlikely enough to have any practical impact.
-- 
Stefan Richter
-=====-==-== -=== ==---
http://arcgraph.de/sr/



