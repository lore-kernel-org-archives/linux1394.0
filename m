Date: Wed, 20 May 2009 14:13:55 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [RFC PATCH] firewire-ipv4
Message-ID: <20090520181355.GC1117@redhat.com>
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
	<4A144130.9090805@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4A144130.9090805@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, May 20, 2009 at 07:43:12PM +0200, Stefan Richter wrote:
> Stefan Richter wrote:
> >How do we best use the 16 bytes of netdev->name?  I would suggest 
> >"firewire%d".  Or will there be a pressing need to distinguish these 
> >interfaces from those of a hypothetical future IPv6-over-1394 driver? 
> >(If such a driver will require separate interfaces at all.)
> 
> PS:  Don't IPv4 and IPv6 usually share a netdev instance?  I don't now 
> because I always only used v4, also over Ethernet.

They seem to, at least according to "ifconfig" and "ip addr".
Ethernet drivers don't need to do the protocol-specific packet
re-encoding that we do, though, so it's easier for them.

			-- JF



