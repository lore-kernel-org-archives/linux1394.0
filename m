Message-ID: <50F10E94.9090302@gmail.com>
Date: Sat, 12 Jan 2013 08:19:48 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: IPv6 over firewire
References: <50EF1AEB.1080704@gmail.com> <20130110210912.09c62d38@stein>
In-Reply-To: <20130110210912.09c62d38@stein>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: yoshfuji@linux-ipv6.org, linux1394-devel@lists.sourceforge.net

>    - The move of struct fwnet_device from drivers/firewire/net.c into
>      include/linux/firewire.h, the inclusion of <linux/firewire.h> into
>      net/ipv6/ndisc.c, and the use of <linux/firewire.h> definitions in
>      net/ipv6/ndisc.c need to be undone.
>    - Instead, the dependencies should be solved such that
>      include/net/ndisc.h (or whatever net header would be appropriate for
>      these kinds of definitions) defines RFC 3146 specific structs or/and
>      functions (or extensions of existing functions by additional
>      arguments) or/and driver ops (alias methods alias callbacks, in the
>      style of net_device.header_ops and the likes).  Then, both
>      net/ipv6/ndisc.c and drivers/firewire/net.c would use these new RFC
>      3146 related definitions but net/ipv6/ndisc.c would not become a user
>      of any <linux/firewire.h> definitions.


Just to know if I understood you correctly. You want to have a function 
pointer in struct net_device like fill_link_layer_option(). This 
function pointer has to be set when allocating a struct net_device object.

This is certainly possible, but if I do so, I'd assume that then _every_ 
network device (ethernet, infiniband, ...) in linux has to implement 
such a function. Otherwise, I think the ndisc code only for a firewire 
net device will call the callback function. So I would introduce a 
callback routine in struct net_device just for firewire.

The problem is, that right now, firewire is the _only_ device that 
requires this special link layer option format. All other network device 
do not require this right now. So I ask myself if its worth to introduce 
this callback routine just for firewire.

Regards,

Stephan




