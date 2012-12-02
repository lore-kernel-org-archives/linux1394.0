Date: Sun, 2 Dec 2012 20:38:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Patch V2] firewire: net: Fix handling of fragmented
	multicast/broadcast packets.
Message-ID: <20121202203838.4e6de5e8@stein>
In-Reply-To: <1354129472-4767-1-git-send-email-stephan.gatzka@gmail.com>
References: <1354129472-4767-1-git-send-email-stephan.gatzka@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 28 Stephan Gatzka wrote:
> This patch fixes both the transmit and receive portion of sending
> fragmented mutlicast and broadcast packets.
> 
> The transmit section was broken because the offset for INTFRAG and
> LASTFRAG packets were just miscalculated by IEEE1394_GASP_HDR_SIZE (which
> was reserved with skb_push() in fwnet_send_packet).
> 
> The receive section was broken because in fwnet_incoming_packet is a call
> to fwnet_peer_find_by_node_id(). Called with generation == -1 it will
> not find a peer and the partial datagrams are associated to a peer.
> 
> Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
> Cc: stable <stable@vger.kernel.org>
[...]

Committed to linux1394.git.
-- 
Stefan Richter
-=====-===-- ==-- ---=-
http://arcgraph.de/sr/



