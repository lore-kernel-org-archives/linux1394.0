From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050505204425.GA1851@phunnypharm.org>
References: <20050505183835.GW31050@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050505183835.GW31050@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 14:07:18 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, May 05, 2005 at 02:38:35PM -0400, Jody McIntyre wrote:
> I'm still seeing premature packet expiries resulting in "no tlabel
> match" problems when the reply packet comes back (the packet expires
> while still in the send queue) on one of my systems.  Any thoughts on
> the following patch?  It fixes the problem for me and seems clean
> enough.  The highest possible split transaction timeout is just under
> 4 seconds, so 10 seconds should be fine.  The only alternative I can
> think of is to flag a packet as "still queued" and check that in
> calculate_expire().  Comments?

This might cause problems when packets never get ack'd. The timeout
queue would fill up, and we would run out of tlabels, right?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



