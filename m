Message-ID: <438B8077.6050905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
References: <200511261510.jAQF9mXm010123@einhorn.in-berlin.de> <20051128192328.GI20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051128192328.GI20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 14:13:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, Will Dormann <wdormann@yahoo.com>

Jody McIntyre wrote:
> On Sat, Nov 26, 2005 at 04:09:33PM +0100, Stefan Richter wrote:
...
>>+		struct hpsb_packet *packet = hpsb_make_phypacket(host,
>>+			0x003c0000 | NODEID_TO_NODE(host->node_id) << 24);
> 
> Can you #define that value this in a header (ieee1394.h maybe?)

OK, I will send an update.

BTW, it seems I have missed something:

>>+		if (packet) {
   +			packet->no_waiter = 1;
>>+			packet->generation = get_hpsb_generation(host);
>>+			err = hpsb_send_packet(packet);
-- 
Stefan Richter
-=====-=-=-= =-== ===--
http://arcgraph.de/sr/



