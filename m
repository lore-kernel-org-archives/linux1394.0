From: Ben Collins <bcollins@debian.org>
Subject: Re: (complete) Re: Video1394 Conversion to PCI DMA
Message-ID: <20030202181833.GT18286@phunnypharm.org>
References: <20030201055648.GO18286@phunnypharm.org> <20030202175147.GS18286@phunnypharm.org> <1044209352.1213.2.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1044209352.1213.2.camel@Godzilla>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 10:22:37 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, Feb 02, 2003 at 10:09:11AM -0800, Mark Knecht wrote:
> On Sun, 2003-02-02 at 09:51, Ben Collins wrote:
> >. We've
> > pretty much lost 2.4.x compatibility in trunk now and I don't plan on
> > working on getting it fixed (I'd be willing to take sane patches,
> > maybe).
> > 
> 
> Ben,
>    Can you clarify please? I'm probably just misunderstanding.
> 
>    Are you taking a decision here that 2.4.X is no longer supported?

You are way behind. There is a branches/linux-2.4/ directory that we
created just for stable patches and fixes that get synced to 2.4.x
proper (for example, I just did a sync with Marcelo this past week from
that branch).

Fixes get backported to this branch. Our main trunk is turning into
2.5.x only because some of the things we need to do to get it to work
with 2.5.x are not directly compatible with 2.4.x. That doesn't mean
2.4.x isn't supported.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



