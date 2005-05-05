From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050505234510.GA14680@phunnypharm.org>
References: <20050505183835.GW31050@conscoop.ottawa.on.ca> <20050505204425.GA1851@phunnypharm.org> <20050505205934.GB31050@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050505205934.GB31050@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 16:42:55 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, May 05, 2005 at 04:59:34PM -0400, Jody McIntyre wrote:
> On Thu, May 05, 2005 at 04:44:25PM -0400, Ben Collins wrote:
> 
> > This might cause problems when packets never get ack'd. The timeout
> > queue would fill up, and we would run out of tlabels, right?
> 
> packet->sendtime is still updated when the packet has been sent by the
> card.  Before r1245, it was 0 until this point.  In r1245, I changed it
> to be set to jiffies, which fixed some premature expiries, but the new
> fix (setting to jiffies + 10 * HZ) seems to fix them all.
> 
> On furthur reflection, there's another problem with the current code: it
> is possible to reuse a tlabel.  Consider:
>  - Packet gets a tlabel, is queued for transmission.
>  - Packet expires prematurely, tlabel returned to pool.
>  - New packet is queued with the same tlabel.
>  - Packet is sent.

I can't see this being a problem, since until the tlabel means nothing
until it's been put on the wire.

What could cause such a long delay between a packet being queued and
actually being sent? That to me seems like a problem needing attention.
Having a packet on the queue for 10 seconds (or even a couple of seconds)
just doesn't make sense.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



