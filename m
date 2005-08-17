Message-ID: <43032B72.2030206@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: support for slow links or slow 1394b phys
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 17 05:21:32 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

I wrote on 2005-08-13:
> The core-internal speed map contains too high values for nodes that
> have a link speed < PHY speed, or for 1394b PHYs that are less than
> S800 capable. The fix adds a probing function to nodemgr's config ROM
> fetching routine which tries different speeds if an access problem was
> encountered and adjusts the speed map to the maximum working speed.
...
> +/* Probe and correct the speed map entry for nodes with link speed < PHY speed
> + * and for 1394b nodes with PHY speed < IEEE1394_SPEED_MAX  */
> +static int nodemgr_check_speed(int ret, struct nodemgr_csr_info *ci, u64 addr,
> +			       quadlet_t *buffer)

This patch accesses the speed map in an unsecure manner. I need to add 
bus generation checks to nodemgr_check_speed(). I will post an update RSN.
-- 
Stefan Richter
-=====-=-=-= =--- =---=
http://arcgraph.de/sr/



