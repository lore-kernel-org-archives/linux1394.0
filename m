Message-ID: <20090520211943.28831.qmail@stuge.se>
Date: Wed, 20 May 2009 23:19:43 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
	<20090520181123.GB1117@redhat.com>
	<4A14712B.9070608@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4A14712B.9070608@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> > Until then, how about "firewire-ipv4-%d"?

Nonono.

Unless 1394 specifically limits supported protocols anything above
ethernet (ip v4 or v6, ipx, netbios, and so on) simply does not have
a place in the interface name. It is a gross layering violation.


> BTW, Mac OS X calls the interfaces "fw%d" and shares them between
> IPv4 and IPv6.

fw%d is short and sweet!


//Peter



