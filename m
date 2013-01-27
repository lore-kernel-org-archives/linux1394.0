Message-ID: <51057FEF.9090006@linux-ipv6.org>
Date: Mon, 28 Jan 2013 04:28:47 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: [RFC:] struct net_device_ops: Add function pointer to fill device
	specific ndisc information
References: <50FC2EE4.3080705@gmail.com> <50FC3BB1.4070005@linux-ipv6.org>
	<50FC6068.3020302@gmail.com> <50FCA825.7070609@linux-ipv6.org>
	<50FCDF5D.3060300@gmail.com> <20130121083957.6e2c5a68@stein>
	<50FD962B.8020500@gmail.com> <50FD9DB7.60802@linux-ipv6.org>
	<50FDB039.2070604@gmail.com> <20130127154332.6b5730f9@stein>
	<5105621F.4040408@gmail.com>
In-Reply-To: <5105621F.4040408@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev <netdev@vger.kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>

Stephan Gatzka wrote:

>> I am not a contributor to net/, hence don't have a say over how the
>> networking APIs should evolve.
>>
>> Any solution is fine with me, as long as net/ does not use any definitions
>> or declarations from <linux/firewire.h>.
> 
> O.k. then I will go for Yoshifujis "extended hwaddress" approch.
> 
> I think I will divide all the stuff into two major pieces:
> 
> First I will rewrite the existing IPv4 over Firewire driver to use the notification mechanisms and also generate the RFC2734 ARP packets in the arp code.
> 
> Then I'll implement the IPv6 stuff based on that IPv4 solution.

I even think that we do not need to have event notification if we
can just use max_rec, sspd and fifo embedded in the destination
"MAC address" in the sending packet.

--yosshfuji



