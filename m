Message-ID: <44CB34C1.5010400@s5r6.in-berlin.de>
Date: Sat, 29 Jul 2006 12:13:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
References: <200607252341.k6PNfhIn016798@auster.physics.adelaide.edu.au>
	<CA698356-24B4-41D0-A3F5-4E3C94026D20@dasice.com>
	<44CB2E38.4010501@s5r6.in-berlin.de>
In-Reply-To: <44CB2E38.4010501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dave <linux1394-devel@dasice.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Broadcast transactions must be sent at a speed that is supported by 
> all links and cable hops. [...]  I suppose we could optimize the code
> to send at the minimum speed supported by all nodes.

Dave,

since you certainly use only S800 capable hardware, you could simply replace

	if (packet->type == hpsb_async &&
	    NODEID_TO_NODE(packet->node_id) != ALL_NODES)
		packet->speed_code =
			host->speed[NODEID_TO_NODE(packet->node_id)];

in linux/drivers/ieee1394_core.c::hpsb_send_packet() by

	if (packet->type == hpsb_async)
		packet->speed_code = IEEE1394_SPEED_800;

as a quick local hack. Unless you get iso streaming to work, that is.
-- 
Stefan Richter
-=====-=-==- -=== ===-=
http://arcgraph.de/sr/



