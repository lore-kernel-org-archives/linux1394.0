From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
Message-ID: <20050203144601.GD19829@phunnypharm.org>
References: <20050202182910.GB21958@conscoop.ottawa.on.ca> <20050202204335.GA19829@phunnypharm.org> <20050202223716.GJ21958@conscoop.ottawa.on.ca> <20050203024344.GB19829@phunnypharm.org> <4201AC1E.2000508@osdl.org>
Mime-Version: 1.0
In-Reply-To: <4201AC1E.2000508@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  3 08:06:21 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

> The main point for me is that the ieee1394 patches need to be
> merged into -mm (see Andrew's request in the URL above), so that
> they can have some exposure/testing, and that hasn't been happening.
> 
> Will someone pick that up on a regular basis?
> It does take some time, as I'm sure you (Ben) are well aware.

The easiest thing to do is someone setup a bk repo of their own, and sync
patches from SVN (and only SVN, I don't want -mm/bk becoming different
from the main repo) to this bk repo. Then -mm can pick up these changes
without problems.

That's how Andrew used to get them from me.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



