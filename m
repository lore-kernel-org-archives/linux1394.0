Message-ID: <50FCE228.3090801@gmail.com>
Date: Mon, 21 Jan 2013 07:37:28 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [RFC:] struct net_device_ops: Add function pointer to fill device
	specific ndisc information
References: <50FC2EE4.3080705@gmail.com> <50FC3BB1.4070005@linux-ipv6.org>
In-Reply-To: <50FC3BB1.4070005@linux-ipv6.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: netdev <netdev@vger.kernel.org>, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>

> [ARP and NDISC]
> - both can be handled in more natural way.
> -- You will not need to mangle those packets when
>     sending/receiving.

This is also true if we introduce a function pointer. My last 
implementation does not mangle packets in the driver.

> -- You do not need to inspect ARP/NDISC packet.
>     By using netevent notification mechanism, you can
>     learn peer parameters.

That is worth to investigate. Will I get notifications when a ARP/NDISC 
will be send or only if the stack received ARP/NDISC packets? However, I 
can't see how this will help to get the firewire specific information 
into the ARP/NDISC packet. This has to be done either via the suggested 
function pointer or your extension of the mac address.



