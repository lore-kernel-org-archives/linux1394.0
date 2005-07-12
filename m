From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] refrigerator change in Linux 2.6.13
Message-ID: <20050712203825.GU10001@conscoop.ottawa.on.ca>
References: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de> <20050709104424.3c1c3178.rdunlap@xenotime.net>
Mime-Version: 1.0
In-Reply-To: <20050709104424.3c1c3178.rdunlap@xenotime.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 12 13:44:14 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: randy_dunlap <rdunlap@xenotime.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sat, Jul 09, 2005 at 10:44:24AM -0700, randy_dunlap wrote:

> You realize that no other in-kernel-tree subsystem tries to maintain
> 2.6.* source level compatibility, right?

I don't think anyone is trying to maintain this.  We just warn people
when it breaks, as Stefan pointed out.

> And that no other in-kernel-tree subsystem tries to support
> out-of-tree drivers the way that linux1394 does, right?
> (e.g., CONFIG_IEEE1394_FULL_API or whatever it is called)
> 
> And that no other kernel subsystem uses SVN for maintaining
> patches that are not yet submitted...
> However, I wouldn't want to push git for that either.

I did use BK.  I've been experimenting with git and mercurial on my own
but haven't had the chance to setup a public tree yet, mainly because
neither tool seems mature enough yet.

> Has anyone considered using quilt and a patch-series for
> maintaining pending patches?

That's what I do (and did, when I was using BK.)  I could publish it
somewhere if that's useful to people.

> linux1394 really needs to stay more current with mainline
> kernel development (yes, that's just one person's opinion).
> 
> It's not clear whether sbp2 is maintained or orphaned, but
> the only IEEE1394 devices that I have are a hard drive and
> a DVD+/-RW, so I'm willing to try and help out...

sbp2 is officially orphaned, mainly to encourage anyone with time to
pick it up.  It certainly needs some TLC.  I do take trivial patches and
merge changes back from Linus -> SVN when required.  Feel free to take
it over :)

Cheers,
Jody

> 
> ---
> ~Randy
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



