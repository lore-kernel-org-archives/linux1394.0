Message-ID: <471201D7.8090001@s5r6.in-berlin.de>
Date: Sun, 14 Oct 2007 13:47:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Bonding support for eth1394?
References: <FFB081ED-646B-489D-8836-FBA619A57E3E@gmail.com>	<47106EDE.1090601@s5r6.in-berlin.de>	<adair5bm3jf.fsf@cisco.com>	<4711087E.1050005@s5r6.in-berlin.de>
	<20071014021850.9bd7c9ad.billfink@mindspring.com>
In-Reply-To: <20071014021850.9bd7c9ad.billfink@mindspring.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: netdev@vger.kernel.org, Roland Dreier <rdreier@cisco.com>, linux1394-devel@lists.sourceforge.net

Bill Fink wrote:
> I believe the user wanted to bond an eth1394 interface with a normal
> Ethernet interface, and I don't think that will work even with the
> IPoIB bonding changes, since bonding of different fundamental types
> of network interfaces still won't be supported, and I'm pretty sure
> eth1394 is not considered a standard Ethernet interface (different
> MAC address format for one thing).

True, the MAC addresses, frame headers (OSI layer 2?) and so on are
different.  Of course the case which the original poster had in mind,
bonding FireWire with Ethernet, would be at least as interesting as
bonding several FireWire interfaces, since most FireWire equipped
machines come with only one FireWire link and one or two Ethernet links.
-- 
Stefan Richter
-=====-=-=== =-=- -===-
http://arcgraph.de/sr/



