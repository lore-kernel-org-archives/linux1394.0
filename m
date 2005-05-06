From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050506161923.GI31050@conscoop.ottawa.on.ca>
References: <20050505183835.GW31050@conscoop.ottawa.on.ca> <427AB1AF.5060405@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <427AB1AF.5060405@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 09:22:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, May 06, 2005 at 01:52:15AM +0200, Stefan Richter wrote:
> Jody McIntyre wrote:
> >(the packet expires while still in the send queue) on one of my
> >systems.
> 
> Which conditions may lead to this?

I'm not sure why it happens, but it sometimes happens on my laptop with
VERBOSE_DEBUG on.  It's probably because all the printk()s take a
certain amount of time, and happen before the packet is sent.  But
that's just a guess.

> >Any thoughts on the following patch?
> 
> I cannot comment on the technical side. However I think a /* comment */ 
> about why there are 10 seconds added might be beneficial if you are 
> going for the date-in-future approach.

OK.  I'll add a comment.

Jody

> -- 
> Stefan Richter
> -=====-=-=-= -=-= --==-
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: NEC IT Guy Games.
> Get your fingers limbered up and give it your best shot. 4 great events, 4
> opportunities to win big! Highest score wins.NEC IT Guy Games. Play to
> win an NEC 61 plasma display. Visit http://www.necitguy.com/?r=20
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



