Message-ID: <4963E743.7090400@s5r6.in-berlin.de>
Date: Wed, 07 Jan 2009 00:20:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] ieee1394: convert to net_device_ops
References: <20090106145456.37ecedaa@extreme>
In-Reply-To: <20090106145456.37ecedaa@extreme>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephen Hemminger <shemminger@vyatta.com>
Cc: krh@redhat.com, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>

Stephen Hemminger wrote:
> Convert to net_device_ops.
> 
> Signed-off-by: Stephen Hemminger <shemminger@vyatta.com>
> 
> ---
> My goal is to have all drivers found using make allmodconfig using net_device_ops
> by 2.6.28-rc2

You mean 2.6.29-rc2?

Is David going to take patches 1/3...3/3?  If so, here is:
Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Or shall I take them through linux1394-2.6.git?
-- 
Stefan Richter
-=====-==--= ---= --===
http://arcgraph.de/sr/



