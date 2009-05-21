Message-ID: <20090521143348.10029.qmail@stuge.se>
Date: Thu, 21 May 2009 16:33:48 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
	<20090520181123.GB1117@redhat.com>
	<4A14712B.9070608@s5r6.in-berlin.de>
	<20090520211943.28831.qmail@stuge.se>
	<4A1484C1.9070400@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4A1484C1.9070400@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!

Stefan Richter wrote:
> RFC 2734 defines only transport of IPv4 datagrams over IEEE 1394.

Actually it defines more.

--8<-- RFC2734 4.2. Page 8
The ether_type field SHALL indicate the nature of the datagram that
follows, as specified by the following table.

                      ether_type   Datagram
                    +-------------------------+
                    |   0x0800   |   IPv4     |
                    |   0x0806   |   1394 ARP |
                    |   0x8861   |   MCAP     |
                    +-------------------------+

NOTE: Other network protocols, identified by different values of
ether_type, may use the encapsulation formats defined herein but such
use is outside of the scope of this document.
-->8--

So while the end goal is to get IPv4 atop 1394, the process actually
requires creating a transport somewhat similar to plain ethernet.

--8<-- RFC3146 4. Page 1
The ether_type value for IPv6 is 0x86dd.
-->8--

This means the interface is not exclusively ip or ipv4, and thus the
name must remain neutral.


> [BTW, it seems FreeBSD's IP-over-1394 interfaces are called fwip%d.]

That seems unfortunate to me. It suggests that the interface doesn't
understand ARP, which it must.


I think the short and sweet fw%d form is very pretty. :)


//Peter



