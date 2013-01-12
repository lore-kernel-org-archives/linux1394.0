Message-ID: <50F10C53.4000803@gmail.com>
Date: Sat, 12 Jan 2013 08:10:11 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: IPv6 over firewire
References: <50EF1AEB.1080704@gmail.com> <50EFE095.2040505@linux-ipv6.org>
In-Reply-To: <50EFE095.2040505@linux-ipv6.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de


> And, last but big issue is, well, packet inspection at
> driver level.  For example, you use ndisc_parse_options()
> and code depends on CONFIG_IPV6=y.

Good point. Of course I can make firewire-net dependent from IPv6.

The other option is to build a separate firewire_ipv6 module. 
Implementing that looks easy enough. From the original firewire net 
driver I just need a hook to register a function that investigates 
incoming packets for IPv6 link layer option. In addition, 
fwnet_peer_find_by_guid must be exported.

Stefan, what is your opinion on that?





