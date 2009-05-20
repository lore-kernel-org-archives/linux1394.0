Message-ID: <4A144057.4050501@s5r6.in-berlin.de>
Date: Wed, 20 May 2009 19:39:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>
In-Reply-To: <20090508220910.GA12374@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> +	netdev = alloc_netdev ( sizeof(*priv), "fw-ipv4-%d", ipv4_init_dev );

A question about the most crucial aspect of the driver. :-)

How do we best use the 16 bytes of netdev->name?  I would suggest 
"firewire%d".  Or will there be a pressing need to distinguish these 
interfaces from those of a hypothetical future IPv6-over-1394 driver? 
(If such a driver will require separate interfaces at all.)

We should make it very obvious to users which kind of plug is associated 
with this network interface.  "fw" could mean other things.  People 
could mistake it for some kind of personal firewall.

The by far biggest bug of eth1394 is that it names its interfaces eth%d. 
Consequently, distributors blacklisted the driver because people where 
confused, and networking configuration was seriously messed up when 
hardware initialization order changed.  (Apparently distributors never 
had the idea to get in touch with the driver maintainers to request a 
better name template for eth1394's interfaces.)
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



