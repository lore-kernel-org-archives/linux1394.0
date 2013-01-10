Date: Thu, 10 Jan 2013 21:09:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: IPv6 over firewire
Message-ID: <20130110210912.09c62d38@stein>
In-Reply-To: <50EF1AEB.1080704@gmail.com>
References: <50EF1AEB.1080704@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: yoshfuji@linux-ipv6.org, linux1394-devel@lists.sourceforge.net

On Jan 10 Stephan Gatzka wrote:
> Meanwhile I got access to a MacOS X Snow Leopard system and I was able 
> to test my implementation against it. I experienced not problems and now 
> I'm confident that the implementation is good and stable.

Very nice.  Alas I couldn't find the time to test your preliminary patch
from linux1394-devel last week.  I may have some spare time later this
month or next month.

> The next step for me is o chop the big patch into digestible chunks. 
> Because I made some more changes in the ndisc code I would post the new 
> patch set both here and to the netdev mailing list. I also think that it 
> easier to apply the whole stuff to the net git repository and not to the 
> linux1394 repository.

Relative to mentioned preliminary patch, there need to be some cleanups
done, in my opinion:
  - The move of struct fwnet_device from drivers/firewire/net.c into
    include/linux/firewire.h, the inclusion of <linux/firewire.h> into
    net/ipv6/ndisc.c, and the use of <linux/firewire.h> definitions in
    net/ipv6/ndisc.c need to be undone.
  - Instead, the dependencies should be solved such that
    include/net/ndisc.h (or whatever net header would be appropriate for
    these kinds of definitions) defines RFC 3146 specific structs or/and
    functions (or extensions of existing functions by additional
    arguments) or/and driver ops (alias methods alias callbacks, in the
    style of net_device.header_ops and the likes).  Then, both
    net/ipv6/ndisc.c and drivers/firewire/net.c would use these new RFC
    3146 related definitions but net/ipv6/ndisc.c would not become a user
    of any <linux/firewire.h> definitions.
-- 
Stefan Richter
-=====-===-= ---= -=-=-
http://arcgraph.de/sr/



