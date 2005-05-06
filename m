From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050506145712.GG31050@conscoop.ottawa.on.ca>
References: <20050505183835.GW31050@conscoop.ottawa.on.ca> <20050505204425.GA1851@phunnypharm.org> <20050505205934.GB31050@conscoop.ottawa.on.ca> <20050505234510.GA14680@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20050505234510.GA14680@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 07:58:23 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, May 05, 2005 at 07:45:10PM -0400, Ben Collins wrote:
> On Thu, May 05, 2005 at 04:59:34PM -0400, Jody McIntyre wrote:
> > 
> > On furthur reflection, there's another problem with the current code: it
> > is possible to reuse a tlabel.  Consider:
> >  - Packet gets a tlabel, is queued for transmission.
> >  - Packet expires prematurely, tlabel returned to pool.
> >  - New packet is queued with the same tlabel.
> >  - Packet is sent.
> 
> I can't see this being a problem, since until the tlabel means nothing
> until it's been put on the wire.

It seems we _do_ send packets that expire prematurely.  I know this
because we get reply packets to them, which is what alerted me to the
problem in the first place.  I haven't looked in to why this happens.

> What could cause such a long delay between a packet being queued and
> actually being sent? That to me seems like a problem needing attention.
> Having a packet on the queue for 10 seconds (or even a couple of seconds)
> just doesn't make sense.

I can't think of anything that would cause such a long delay.  I'm just
saying it's _possible_.  But you're right - I'll leave it as 10 seconds
so that in the unlikely event packets do end up on the queue for that
long, we notice the problem and can fix the underlying bug.

Jody

> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/

-- 



