From: Andreas Bombe <bombe@informatik.tu-muenchen.de>
Subject: Re: UPDATE: Per node tlabel's now implemented
Message-ID: <20021014231928.GA8873@infernal.debian.net>
References: <20021014125955.GA1493@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021014125955.GA1493@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 16:21:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Mon, Oct 14, 2002 at 08:59:55AM -0400, Ben Collins wrote:
> I've gone and done it. I need some folks with lots of nodes to bang on
> this though (I only have 2 plus my host).
> 
> The way it works now, there's a tlabel pool attached to hpsb_host and
> each node_entry. hpsb_get_tlabel checks to see if the nodeid is
> available from the nodemgr. If it is, it uses that tpool, if not it uses
> the generic host tpool.

Why actually have the tlabel pool linked to nodemgr?  These labels don't
survive a bus reset anyway.

> This means that for the entire time we are doing node probes in nodemgr,
> we are using the hosts tlabel's. What I am worried about is somehow a
> tlabel goes out from the hosts tlabel pool, and then subsequently the
> nodes pool becomes available, and a same label packet is then sent out.

One simple solution for that case I could think of would be to only use,
say, tlabels 0-59 for node specific tlabels and reserve 60-63 for bus
global tlabels.  This means that without the pool available only 4
transactions can be outstanding per node, which should be good enough.

> 2) Always check the error return of hpsb_get_tlabel. Nothing ever
> checked this, and they should have.

If wait was 1, it was supposed to always succeed (after waiting for
whatever time was neccessary).  Rare failure cases could have been
catched by the generation code.

Not checking while not waiting was however always an error.

-- 
Andreas Bombe <bombe@informatik.tu-muenchen.de>    DSA key 0x04880A44



