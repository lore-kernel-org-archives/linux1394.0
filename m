Message-ID: <20090520210611.25449.qmail@stuge.se>
Date: Wed, 20 May 2009 23:06:11 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
	<4A144130.9090805@s5r6.in-berlin.de>
	<20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4A144130.9090805@s5r6.in-berlin.de>
	<4A144057.4050501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> > +	netdev = alloc_netdev ( sizeof(*priv), "fw-ipv4-%d", ipv4_init_dev );

Suggest fweth%d or fwip%d if the netdev is really limited to
exclusively IP traffic.


Stefan Richter wrote:
> PS:  Don't IPv4 and IPv6 usually share a netdev instance?  I don't
> now because I always only used v4, also over Ethernet.

There can be any number of protocols on top of ethernet devices.
Question for the device name is if 1394 limits that somehow.


//Peter



