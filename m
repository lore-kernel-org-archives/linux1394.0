From: Ben Collins <bcollins@debian.org>
Subject: UPDATE: Per node tlabel's now implemented
Message-ID: <20021014125955.GA1493@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 06:00:09 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've gone and done it. I need some folks with lots of nodes to bang on
this though (I only have 2 plus my host).

The way it works now, there's a tlabel pool attached to hpsb_host and
each node_entry. hpsb_get_tlabel checks to see if the nodeid is
available from the nodemgr. If it is, it uses that tpool, if not it uses
the generic host tpool.

The only two reasons it might occur that the node_entry is not
available (that I can think of) is if we are in a bus reset and are just
now probing the new node, or the node was never able to be queried and
somehow we are sending it raw packets.

I can't recall if we even support sending packets to nodes that were not
able to be probed by the nodemgr. I'd have to check the code paths for
that. I doubt this case will be often anyway.

This means that for the entire time we are doing node probes in nodemgr,
we are using the hosts tlabel's. What I am worried about is somehow a
tlabel goes out from the hosts tlabel pool, and then subsequently the
nodes pool becomes available, and a same label packet is then sent out.

Someone with a lot of nodes would be doing me a big favor if they could
do a lot of arbitrary bus resets (real stress test) to see how it gets
handled.

WARNING WARNING: Users of the old get_tlabel need to know that they
should have always been checking two things:

1) If you passed 1 for wait, you should have been checking
is_interrupt(). This caused me some grief night before last, even though
it was my own stupidity. The new hpsb_get_tlabel will ignore wait if
in_interrupt(), so you may get an unexpected error return. See #2

2) Always check the error return of hpsb_get_tlabel. Nothing ever
checked this, and they should have.


There are code paths where get_tlabel could have been called
in_interrupt, even though wait was 1. This would have caused a
"scheduling while in interrupt" oops. We couldn't simply return an error
though, because none of the users of get_tlabel were checking for it.
It's a brand new day now.


Thanks

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



