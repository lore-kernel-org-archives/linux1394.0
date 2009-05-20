Message-ID: <4A144130.9090805@s5r6.in-berlin.de>
Date: Wed, 20 May 2009 19:43:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
In-Reply-To: <4A144057.4050501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> How do we best use the 16 bytes of netdev->name?  I would suggest 
> "firewire%d".  Or will there be a pressing need to distinguish these 
> interfaces from those of a hypothetical future IPv6-over-1394 driver? 
> (If such a driver will require separate interfaces at all.)

PS:  Don't IPv4 and IPv6 usually share a netdev instance?  I don't now 
because I always only used v4, also over Ethernet.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



