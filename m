Message-ID: <43E8E85E.9070703@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: distinguishing remote/local nodes?
References: <1139310477.25972.15.camel@localhost> <43E8E6A9.50808@s5r6.in-berlin.de>
In-Reply-To: <43E8E6A9.50808@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 10:36:32 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net

I wrote:
> Johannes Berg wrote:
>> For mem1394 I'd like to not add a device for local nodes since that's
>> pretty useless. So far I haven't figured out though how to distinguish
>> between remote and local nodes so I can skip local ones.
> 
> I'd say
>     node_entry->nodeid == node_entry->host->node_id &&
>     hpsb_node_entry_valid(node_entry)

If you don't do anything with the local node you could certainly omit 
the hpsb_node_entry_valid() call. I guess you won't deal with (create 
device files for) currently invalid nodes. %-)
-- 
Stefan Richter
-=====-=-==- --=- --===
http://arcgraph.de/sr/



