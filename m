Message-ID: <4BD0A277.9050707@s5r6.in-berlin.de>
Date: Thu, 22 Apr 2010 21:24:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Additional issues with libraw1394 & juju
References: <1271959569.3190.377.camel@thor>
In-Reply-To: <1271959569.3190.377.camel@thor>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> Second: It's relatively easy to saturate the 64 transaction labels
> available when doing quadlet reads even on an S400 bus. I have yet to
> saturate the 'old' drivers. 

Could you give Clemens' recent patch a try?
http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commitdiff;h=7906054f0d597246178b3154adca76de29913aa5

> I'd propose at least 4x that number.

With Clemens' patch, the only remaining way to get more tlabels is to
manage the bitmap of free/used tlabels per node (like the old ieee1394
driver does) rather than per bus.  This wouldn't help you though if you
see tlabel exhaustion already in traffic between only two nodes.

> Third:	When the kernel driver "rediscovers" a device (see trace log
> below), it doesn't reset the transaction label mask. Unfortunately, a
> user-mode client has no way of knowing this sequence has taken place.
> So, for example, if the client continues to re-transact after an
> RCODE_SEND_ERROR, the flush timer will continually get pushed up which
> stalemates the client (no transaction will ever be possible until the
> client gives up).

IIRC, the flush timer update issue has been pointed out as a
theoretically possible one a while ago.  Until now it wasn't reported to
show up in real world usage.

(Could be that there was a posting from somebody who had difficulties
sending lots of requests in non-blocking fashion but didn't trace it
down to a tlabel recycling related problem.)

I don't see any connection to device rediscovery though.

> I'm not sure what the fix is here: should the flush
> timer reset happen *after* determining if a transaction label is
> available (in core-transaction.c/fw_send_request()) or should the label
> mask be cleared (in core-device.c/lookup_existing_device())?

Definitely not the latter.  Transaction layer and node management layer
are not at all connected like that.

This seems very much to be an issue that is local to
core-transaction.c's flush timer handling.

[...]
> Fourth and last: I suspect that it's possible for a user-mode client to
> force the driver to permanently dump the local node. If a client is
> saturating the driver with quadlet reads and a bus reset occurs, the
> driver may be unable to read the config rom header (since it uses the
> transaction layer to do so). After 5 retries, it will dump the local
> node. I've observed this but didn't realize the significance at the
> time. When I have a moment, I'll try to reproduce this.

AFAICT this is just one of the possible symptoms that follow from
problem #3, not a separate bug.

If the client sends his bombardment to a different node ID than the
local node's, this symptom could be avoided by having per-node tlabel
pools instead of the shared per-bus pool.  But it wouldn't fix the
actual bug, and it would still happen if the client sends requests to
the node ID which happens to be the local node's at that time.
-- 
Stefan Richter
-=====-==-=- -=-- =-==-
http://arcgraph.de/sr/



