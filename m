Message-ID: <43E8E6A9.50808@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: distinguishing remote/local nodes?
References: <1139310477.25972.15.camel@localhost>
In-Reply-To: <1139310477.25972.15.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 10:29:13 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> For mem1394 I'd like to not add a device for local nodes since that's
> pretty useless. So far I haven't figured out though how to distinguish
> between remote and local nodes so I can skip local ones.

I'd say
	node_entry->nodeid == node_entry->host->node_id &&
	hpsb_node_entry_valid(node_entry)
-- 
Stefan Richter
-=====-=-==- --=- --===
http://arcgraph.de/sr/



