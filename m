Message-ID: <41CF3A27.2000000@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: A solution for bus resets
References: <1103902547.3839.16.camel@kino.dennedy.org>	<20041225.010404.130242971.ppercot@free.fr>	<41CD5915.7020105@s5r6.in-berlin.de> <20041225.175334.74756984.ppercot@free.fr>
In-Reply-To: <20041225.175334.74756984.ppercot@free.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 26 14:24:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Patrick Percot <ppercot@free.fr>

Patrick Percot wrote:
> I put the code in nodemgr_do_irm_duties :
> 
> 		else {
> 			HPSB_DEBUG("The root node is not cycle master capable; "
> 				   "selecting a new root node and resetting...");
> 			hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
> 			hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
> 			wait_event_interruptible_timeout(reset_wait_queue, 0, HZ/10);
> 		}
> 
> 
>>>HZ/20 does not work for my hardware. HZ/10 works fine.

>>>But, there is a bad news. It  does not work under 2.6.9 kernel, it works
>>>only under 2.4.28. Do you have an idea ?

I think we still need to understand the real cause of the problem. Could 
you please add HPSB_INFOs into nodemgr_process_unit_directory() which 
show us if and when nodemgr finds a Specifier ID of 0x609e and a Version 
of 0x10483? I would like to verify my hypothesis that the drive's bridge 
gives a config ROM without SBP-2 entries (or no ROM at all?) back to the 
nodemgr under some circumstances.
-- 
Stefan Richter
-=====-=-=-- ==-- ==-=-
http://arcgraph.de/sr/



