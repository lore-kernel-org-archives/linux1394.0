From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050506161058.GD14680@phunnypharm.org>
References: <20050505183835.GW31050@conscoop.ottawa.on.ca> <20050505204425.GA1851@phunnypharm.org> <20050505205934.GB31050@conscoop.ottawa.on.ca> <20050505234510.GA14680@phunnypharm.org> <20050506145712.GG31050@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050506145712.GG31050@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 09:36:38 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

> > > On furthur reflection, there's another problem with the current code: it
> > > is possible to reuse a tlabel.  Consider:
> > >  - Packet gets a tlabel, is queued for transmission.
> > >  - Packet expires prematurely, tlabel returned to pool.
> > >  - New packet is queued with the same tlabel.
> > >  - Packet is sent.
> > 
> > I can't see this being a problem, since until the tlabel means nothing
> > until it's been put on the wire.
> 
> It seems we _do_ send packets that expire prematurely.  I know this
> because we get reply packets to them, which is what alerted me to the
> problem in the first place.  I haven't looked in to why this happens.

I missed the last part of your scenario. Expire packets being sent, but if
the packet expires, I would have expected it to be removed and pulled from
all queue's. Sounds like a different issue.

> > What could cause such a long delay between a packet being queued and
> > actually being sent? That to me seems like a problem needing attention.
> > Having a packet on the queue for 10 seconds (or even a couple of seconds)
> > just doesn't make sense.
> 
> I can't think of anything that would cause such a long delay.  I'm just
> saying it's _possible_.  But you're right - I'll leave it as 10 seconds
> so that in the unlikely event packets do end up on the queue for that
> long, we notice the problem and can fix the underlying bug.

Ok.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



