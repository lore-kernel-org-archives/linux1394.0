From: Ben Collins <bcollins@debian.org>
Subject: Re: UPDATE: Per node tlabel's now implemented
Message-ID: <20021015001920.GA2962@phunnypharm.org>
References: <20021014125955.GA1493@phunnypharm.org> <20021014231928.GA8873@infernal.debian.net>
Mime-Version: 1.0
In-Reply-To: <20021014231928.GA8873@infernal.debian.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 17:20:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, Oct 15, 2002 at 01:19:28AM +0200, Andreas Bombe wrote:
> On Mon, Oct 14, 2002 at 08:59:55AM -0400, Ben Collins wrote:
> > I've gone and done it. I need some folks with lots of nodes to bang on
> > this though (I only have 2 plus my host).
> > 
> > The way it works now, there's a tlabel pool attached to hpsb_host and
> > each node_entry. hpsb_get_tlabel checks to see if the nodeid is
> > available from the nodemgr. If it is, it uses that tpool, if not it uses
> > the generic host tpool.
> 
> Why actually have the tlabel pool linked to nodemgr?  These labels don't
> survive a bus reset anyway.

Because the nodemgr is the only place where we allocate per-node
resources. It's the logical place to allocate it. Otherwise we have to
track yet another per-node resource and introduce another failure point.
I'd rather avoid that.

So far, I don't think we have any cases where a node is on the bus and
active, but is not probed.

> > 2) Always check the error return of hpsb_get_tlabel. Nothing ever
> > checked this, and they should have.
> 
> If wait was 1, it was supposed to always succeed (after waiting for
> whatever time was neccessary).  Rare failure cases could have been
> catched by the generation code.

The problem here was trying to allocate a packet in_interrupt. The only
thing that called get_tlabel with wait=0 was one call in sbp2.c. Made it
hard to call hpsb_make_writepacket et al while in interrupt context,
even if it failed.

Seems most parts of the code knew this and just allocated the entire
packet themselves instead of calling a helper function.

> Not checking while not waiting was however always an error.

Right. That's the obvious one.

And the correct thing here might be to leave it up to the caller to
check if in_interrupt(). For now, this alleviates some of the possible
cases and makes it easier to cleanup some other parts of the code.
Getting the functions to check the return value of hpsb_get_tlabel was
easy enough.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



