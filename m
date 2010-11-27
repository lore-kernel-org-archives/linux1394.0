Date: Sat, 27 Nov 2010 02:18:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Q] How to invalidate ARP cache for a network device from
	within kernel
Message-ID: <20101127021833.328e8942@stein>
In-Reply-To: <1290793099.3716.21.camel@maxim-laptop>
References: <1290793099.3716.21.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Nov 26 Maxim Levitsky wrote:
> However as soon as bus reset happens, the upper layer ARP cache isn't
> invalidated, thus all attempts to send packets to remote node now fail,
> because the additional information (node id and bus address) about
> remote node is now invalid, but ARP core doesn't send ARP requests
> because it has the response in the cache.

When is this a problem?  With nodes which stay on the bus (i.e. are
present before and after the bus reset)?  Or with nodes which go away
and come back much later (but before the old ARP cache entry was cleaned
out)?
-- 
Stefan Richter
-=====-==-=- =-== ==-==
http://arcgraph.de/sr/



