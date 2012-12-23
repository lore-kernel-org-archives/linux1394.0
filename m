Message-ID: <50D74C81.1000400@gmail.com>
Date: Sun, 23 Dec 2012 19:25:05 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: IPv6 over Firewire
References: <50D49659.1000101@gmail.com> <50D4A219.7080807@linux-ipv6.org>
	<50D4ACFA.6040901@gmail.com> <50D4BD2F.7060006@linux-ipv6.org>
	<50D54ED9.6090908@gmail.com> <50D6BF6F.2030207@linux-ipv6.org>
	<50D6E73F.70301@gmail.com> <50D6F488.7060308@linux-ipv6.org>
	<50D7062D.8040901@gmail.com> <50D73ABB.4020800@linux-ipv6.org>
In-Reply-To: <50D73ABB.4020800@linux-ipv6.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de


> Please, please do not alter bits in your driver, to maintain
> extensibility of protocols.
>
> I am definitely okay to have firewire supporting stuff in
> net/ipv6/ndisc.c.  Since we already have notification
> mechanism, I don't think it will be large.
>
O.k., let's try it your way.

I believe the the changes in the transmit portions for ndisc are rather 
simple. All firewire specific information is stored in the private data 
of struct net_device. For the receive section I think I have to change 
something in ndisc_recv_ns(), I'll figure that out. Maybe I need some 
(small) support from you, but I think we can do that off list.

I'll try it out but after Christmas. :)

But I have to emphasize that I really need (read) access to the firewire 
specific portions of the link layer option in the firewire net driver. 
That _is_ necessary to build the relation between the firewire hardware 
address (GUID) and the corresponding firewire node.

Because you mentioned IPSEC: Are the ndisc packets also encrypted? If 
so, I just can't imagine how I can do the mapping of firewire hardware 
addresses and firewire nodes.

@Stefan: Are you o.k. if I go that way?

Regards,

Stephan



