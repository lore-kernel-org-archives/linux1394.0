Message-ID: <50B3CDA0.6070708@gmail.com>
Date: Mon, 26 Nov 2012 21:14:24 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: net: Fix handling of fragmented
	multicast/broadcast packets.
References: <1353957308-10947-1-git-send-email-stephan.gatzka@gmail.com>
	<20121126204612.10a30401@stein>
In-Reply-To: <20121126204612.10a30401@stein>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> On Nov 26 Stephan Gatzka wrote:
>> Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
>
> Could you describe the impact of the bugs in the changelog?

Yes, of course. I'll resend the patch.

The transmit section is broken because the offset for the INTFRAG and 
LASTFRAG packets is just miscalculated by IEEE1394_GASP_HDR_SIZE (which 
was reserved with skb_push() in fwnet_send_packet).

The receive section is broken because in fwnet_incoming_packet is a call 
to fwnet_peer_find_by_node_id(). With generation == -1 it will not find 
a peer and the partial datagrams are associated to a peer.

So I think fragmented multicast/broadcast never worked...

> This is not really an improvement.  There is nothing which ensures that
> source_node_id and generation belong together (or that generation is not
> newer than source_node_id, which is often a sufficient alternative).
 >
 > At the moment I can't think of a good way to determine the generation
 > within which a packet was received by an isochronous reception DMA.

Agree. But multicast/broadcast is always subject to lost packets. I 
think it's worth to implement the FIXME comment in fwnet_update. Maybe 
that's sufficient.




