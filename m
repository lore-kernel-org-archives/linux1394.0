From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
Message-ID: <20050203165504.GQ21958@conscoop.ottawa.on.ca>
References: <20050202182910.GB21958@conscoop.ottawa.on.ca> <20050202204335.GA19829@phunnypharm.org> <20050202223716.GJ21958@conscoop.ottawa.on.ca> <20050203024344.GB19829@phunnypharm.org> <4201AC1E.2000508@osdl.org> <20050203144601.GD19829@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20050203144601.GD19829@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  3 08:57:52 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "Randy.Dunlap" <rddunlap@osdl.org>, linux1394-devel@lists.sourceforge.net

[removing Andreas again]

On Thu, Feb 03, 2005 at 09:46:01AM -0500, Ben Collins wrote:

> The easiest thing to do is someone setup a bk repo of their own, and sync
> patches from SVN (and only SVN, I don't want -mm/bk becoming different
> from the main repo) to this bk repo. Then -mm can pick up these changes
> without problems.

I have a BK repo: bk://linux-1394.bkbits.net/1394-2.6 .  I have synced
all the patches from SVN.  They will appear in the next -mm release.
What is the problem here?

Note that until Tuesday, -mm/bk _was_ different from SVN because nobody
had been merging patches back.  I did that, and Dan committed them
(except for one, and I have since changed my BK tree to match.)

Jody

> 
> That's how Andrew used to get them from me.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/

-- 



