Message-ID: <4309BC74.9010208@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: support for slow links or slow 1394b phys
References: <43032B72.2030206@s5r6.in-berlin.de> <20050822055513.GK2490@kalle.ardoe.net>
In-Reply-To: <20050822055513.GK2490@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 22 04:53:11 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

Hakan Ardo wrote:
> this means that the solution I started on is no longer of interest?

Well, at least I changed my mind completely and recommend the
trial-and-error approach now. This way, the two different problems
1. of link speed < PHY speed and 2. of 1394b PHYs < S800 are solved
by the same code and with comparatively little cost WRT lines of
code.

I hope you don't mind too much that I sent you in a direction which
I now think is not the optimum. I am sorry for that.

However this is just my (current) opinion, and I am not the one to
decide which way to go. Nobody spoke up for or against one or the
other approach after you and I discussed it. Maybe there is still
interest in an extension of the ieee1394 core for async transactions
with forced speed (different from that in the speed map) for other
reasons which I don't see. Anybody?

 > I'd be happy to test your fix once you've got it done...
 >
 > On Wed, Aug 17, 2005 at 02:20:02PM +0200, Stefan Richter wrote:
...
 >> This patch accesses the speed map in an unsecure manner. I need
 >> to add bus generation checks to nodemgr_check_speed().

And the csr spinlock should be taken during write access to the
speedmap, and the map's CRC should be recalculated.

However, even as buggy as my patch still is, it should fulfill
its task reasonably well already.
-- 
Stefan Richter
-=====-=-=-= =--- =-==-
http://arcgraph.de/sr/



