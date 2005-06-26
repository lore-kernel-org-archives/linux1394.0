From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] csr1212.c: array indexes may be out of bound
Message-ID: <20050626211820.GD16451@phunnypharm.org>
References: <200506261009.j5QA92MV017328@einhorn.in-berlin.de> <20050626150944.GB16451@phunnypharm.org> <42BF0FE4.2040003@s5r6.in-berlin.de> <42BF1966.5090006@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42BF1966.5090006@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 26 14:20:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for the explanation.

I'm still a little worried.  If a programmer ran into this bug, it would
be easier to find the problem with an out of bound index causing
corruption or a crash, than having it silently ignored and masked to some
other unpexpected value. Since right now it's just theoretical, let's look
into actually having some sort of error returned, or atleast some
feedback. Without an immenent problem, there's time to do it right.

On Sun, Jun 26, 2005 at 11:08:54PM +0200, Stefan Richter wrote:
> A side note: There are many occasions in the various 1394 drivers where 
> indexes are used without boundary check. Although it might not be a very 
> safe programming style, it is probably acceptable to trust the other 
> drivers to a certain degree.
> 
> csr1212 is a bit of a different matter because of its intended usage as 
> a kernel library and userspace library.
> -- 
> Stefan Richter
> -=====-=-=-= -==- ==-=-
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



