From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 0/7] ieee1394 updates
Message-ID: <20051105233525.GM14318@conscoop.ottawa.on.ca>
References: <435B7411.3080704@s5r6.in-berlin.de> <43668952.6010708@s5r6.in-berlin.de> <20051103234406.GB3062@conscoop.ottawa.on.ca> <20051103225524.GA15620@swissdisk.com> <20051105053014.GK14318@conscoop.ottawa.on.ca> <436C7A97.8010706@s5r6.in-berlin.de> <20051105143323.GL14318@conscoop.ottawa.on.ca> <436CCCC3.10802@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <436CCCC3.10802@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  5 15:37:23 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Nov 05, 2005 at 04:16:19PM +0100, Stefan Richter wrote:

> What I meant is that the diff contains some other unrelated commits, 
> i.e. your sbp2 lock fix plus several of the commits before it (ARM CPU 
> hotplugging, swiotlb branch merge and whatnot).

Oh yeah, you're right.  I'll keep an eye out for that problem in future.

> Maybe you should start over with a fresh clone of Linus' tree after an 
> update of your git tools...?

Yeah, I'm going to do that, to fix that problem and the missing 2
patches.

> I didn't play with git myself yet, only heard that there are temporary 
> problems with it now and then.

um, yeah :)

By the way, do you use Quilt?  I find it really useful for the type of
stuff you're doing.  It's basically a bunch of scripts around patch/diff
that manage a patch series in a fairly intelligent way.

Cheers,
Jody


> -- 
> Stefan Richter
> -=====-=-=-= =-== --=-=
> http://arcgraph.de/sr/

-- 



