Date: Sun, 10 Jun 2007 17:51:12 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: support S100B...S400B and link slower than PHY
In-Reply-To: <tkrat.e9356d82428ee40f@s5r6.in-berlin.de>
Message-ID: <tkrat.76c4a3145533497a@s5r6.in-berlin.de>
References: <466BE813.6040207@s5r6.in-berlin.de>
	<tkrat.e9356d82428ee40f@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

I wrote:
> +	 * Note, we cannot use the bus info block's link_spd as starting point
> +	 * because some buggy firmwares set it lower than necessary and because
> +	 * 1394-1995 nodes do not have the field.

My MacPower Icecube+ (based on OXUF922) does indeed feature "2" as
link_spd although its link and PHY are S800 capable.

Therefore, the stupid speed probe is the only feasible way to determine
the maximum speed of link layers.

And because the link speed may always be less than the PHY port speeds,
there is no use to implement reading of PHY port registers to read
negotiated PHY port speeds of 1394b PHYs.
-- 
Stefan Richter
-=====-=-=== -==- -=-=-
http://arcgraph.de/sr/




