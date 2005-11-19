Message-ID: <437F7E26.5080507@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire Disk behaviour / Genesys chips
References: <43785F19.1050804@users.sourceforge.net> <437F7D95.3070205@s5r6.in-berlin.de>
In-Reply-To: <437F7D95.3070205@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 19 11:38:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: michael-lewis@users.sourceforge.net

I wrote:
> You could add a printk (or HPSB_NOTICE) to 
> drivers/ieee1394/ieee1394_core.c::hpsb_bus_reset() to check whether 
> there are repeated bus resets.

Well, this is actually not necessary. If there are messages from sbp2 
that it attempted to reconnect, then there was also a bus reset.
-- 
Stefan Richter
-=====-=-=-= =-== =--==
http://arcgraph.de/sr/



