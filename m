Message-ID: <4A1484C1.9070400@s5r6.in-berlin.de>
Date: Thu, 21 May 2009 00:31:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>	<4A144057.4050501@s5r6.in-berlin.de>	<20090520181123.GB1117@redhat.com>	<4A14712B.9070608@s5r6.in-berlin.de>
	<20090520211943.28831.qmail@stuge.se>
In-Reply-To: <20090520211943.28831.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
>>> Until then, how about "firewire-ipv4-%d"?
> 
> Nonono.
> 
> Unless 1394 specifically limits supported protocols anything above
> ethernet (ip v4 or v6, ipx, netbios, and so on) simply does not have
> a place in the interface name. It is a gross layering violation.

Well, the eth1394 driver once started with some private implementation 
specific protocol which was only compatible with itself (presumably 
inspired by Ethernet or maybe just by Ethernet's role in the networking 
layer hierarchy).  Later, eth1394 was changed into an RFC 2734 
implementation.  Jay's driver implements RFC 2734 too, as do FreeBSD, 
Mac OS X, a few MS Windows variants, and a few embedded OSs.

RFC 2734 defines only transport of IPv4 datagrams over IEEE 1394.  The 
driver name eth1394 and its naming of its interfaces as eth%d have 
therefore been misleading for quite a few years now.  Jay's current 
choice of fw-ipv4-%d however is entirely correct:  For now it is 
impossible to run any other protocol over these interfaces than IPv4.

But besides RFC 2734, there is RFC 3146 which defines transport of IPv6 
datagrams over IEEE 1394.  FreeBSD and Mac OS X implement it; I don't 
know if other OSs do.

But I am not aware of any specifications or implementations for the 
transport of any other networking protocols with IEEE 1394 as link 
layer, besides IPv4 and v6.

Since a Linux IPv4-over-1394 driver apparently can be extended to IPv6 
by only a few additions (mostly only for address resolution/ mapping of 
IP addresses to IEEE 1212 addresses), it would probably be similarly 
possible to add other protocols by moderate extensions to such a driver. 
However, since there are no specs, nor any need for other networking 
protocols as far as I can tell, this possibility will most certainly 
remain a hypothetical one.

[BTW, it seems FreeBSD's IP-over-1394 interfaces are called fwip%d.]
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



