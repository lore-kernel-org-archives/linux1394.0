Date: Tue, 27 Nov 2012 00:06:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: net: Fix handling of fragmented
	multicast/broadcast packets.
Message-ID: <20121127000613.233a8f7a@stein>
In-Reply-To: <50B3CDA0.6070708@gmail.com>
References: <1353957308-10947-1-git-send-email-stephan.gatzka@gmail.com>
	<20121126204612.10a30401@stein> <50B3CDA0.6070708@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Nov 26 Stephan Gatzka wrote:
[I wrote]
> > Could you describe the impact of the bugs in the changelog?
> 
> Yes, of course. I'll resend the patch.
> 
> The transmit section is broken because the offset for the INTFRAG and 
> LASTFRAG packets is just miscalculated by IEEE1394_GASP_HDR_SIZE (which 
> was reserved with skb_push() in fwnet_send_packet).
> 
> The receive section is broken because in fwnet_incoming_packet is a call 
> to fwnet_peer_find_by_node_id(). With generation == -1 it will not find 
> a peer and the partial datagrams are associated to a peer.
> 
> So I think fragmented multicast/broadcast never worked...
> 
> > This is not really an improvement.  There is nothing which ensures that
> > source_node_id and generation belong together (or that generation is not
> > newer than source_node_id, which is often a sufficient alternative).
>  >
>  > At the moment I can't think of a good way to determine the generation
>  > within which a packet was received by an isochronous reception DMA.
> 
> Agree. But multicast/broadcast is always subject to lost packets.

Hmm, then maybe contrary to what I said on first impulse, it /is/ an
improvement.  Would you add a comment right above where you read the card
generation that this is prone to race condition, but there isn't really
much of a better alternative?

> I think it's worth to implement the FIXME comment in fwnet_update. Maybe 
> that's sufficient.

This wouldn't make it safe against races but could be another
improvement.  The spec says we shall do so.
-- 
Stefan Richter
-=====-===-- =-== ==-==
http://arcgraph.de/sr/



