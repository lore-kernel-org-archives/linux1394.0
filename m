From: Bill Fink <billfink@mindspring.com>
Subject: Re: does anyone have 1394 working on 2.6.9-rcX?
Message-Id: <20040929115214.1d44fa4a.billfink@mindspring.com>
In-Reply-To: <BAY9-F41wPiyAphwFut00006f08@hotmail.com>
References: <BAY9-F41wPiyAphwFut00006f08@hotmail.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 29 08:53:07 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: sean darcy <seandarcy@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 28 Sep 2004, Sean Darcy wrote:

> ls /sys/bus/ieee1394/devices/fw-host0/
> detach_state  is_busmgr     is_irm        node_count    power/
> in_bus_reset  is_cycmst     is_root       nodes_active  selfid_count
> 
> all of which are 0, except for in_bus_reset which is 1.

If in_bus_reset is always 1, then this would seem to be the source
of your problem, since I assume it indicates you're in a bus reset
loop.  This could be caused I guess by either a kernel driver bug
or a hardware or physical cabling issue.

						-Bill



