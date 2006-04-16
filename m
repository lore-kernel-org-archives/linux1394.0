Message-ID: <44426D6A.5060700@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Vendor_id and node_bus_match
References: <4413F4E5.2040701@papillon.ru> <4414072C.4000706@s5r6.in-berlin.de> <4415064D.8060402@papillon.ru>
In-Reply-To: <4415064D.8060402@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 16 09:15:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote on 2006-03-13:
> I'm using 2.4.29 and 2.6.14 sublevels of kernel. When i inserted my 
> driver in 2.4.29 kernel matching function find match both vendor_id and 
> specifier_id (as matching flags was set) but in 2.6.14 kernel matching 
> happens only if i set match on specifier_id. I inserted printk to 
> nodemgr_bus_match to find out what happened and i saw that vendor_id of 
> each device always equal 0.

I had a look at linux-2.4.29/drivers/ieee1394/nodemgr.c now but did 
nowhere see that ne->vendor_id would be copied into ud->vendor_id. IOW I 
don't see hwy 2.4.29 and 2.6.14 could behave differently WRT ud->vendor_id.

> In ConfigROM of my device vendor_id contain in bus_info_block, in 
> module_vendor_id and node_unique_id.

But not within a unit directory, does it?
-- 
Stefan Richter
-=====-=-==- -=-- =----
http://arcgraph.de/sr/



