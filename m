From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050505205934.GB31050@conscoop.ottawa.on.ca>
References: <20050505183835.GW31050@conscoop.ottawa.on.ca> <20050505204425.GA1851@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20050505204425.GA1851@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 14:00:47 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, May 05, 2005 at 04:44:25PM -0400, Ben Collins wrote:

> This might cause problems when packets never get ack'd. The timeout
> queue would fill up, and we would run out of tlabels, right?

packet->sendtime is still updated when the packet has been sent by the
card.  Before r1245, it was 0 until this point.  In r1245, I changed it
to be set to jiffies, which fixed some premature expiries, but the new
fix (setting to jiffies + 10 * HZ) seems to fix them all.

On furthur reflection, there's another problem with the current code: it
is possible to reuse a tlabel.  Consider:
 - Packet gets a tlabel, is queued for transmission.
 - Packet expires prematurely, tlabel returned to pool.
 - New packet is queued with the same tlabel.
 - Packet is sent.

The only concern I have with my patch is that transmitting the packet
could take longer than 10 seconds.  That semes extremely unlikely, but I
think it's possible.  To fix that, we'd either have to use an insanely
long timeout or use a flag, as described before.

Jody

> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/

-- 



