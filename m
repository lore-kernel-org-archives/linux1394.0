From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [PROBLEM] 2.6.1-mm4 ohci1394 oops
Message-ID: <20040117165712.GG611@phunnypharm.org>
References: <20040116152441.5c73a6e7.akpm@osdl.org> <1074296690.11355.4.camel@paragon.slim> <20040116230459.GH1159@phunnypharm.org> <1074333271.10071.4.camel@paragon.slim> <20040117144855.GB611@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040117144855.GB611@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 17 10:00:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Sat, Jan 17, 2004 at 09:48:55AM -0500, Ben Collins wrote:
> > I have currently attached 3 devices to one of the fw controller but they
> > are not seen. If I try gscanbus I get:
> 
> Seems the last commit caused the problem you are seeing. I can atleast
> reproduce this one (I can't reproduce the crashes and lockups other
> people are seeing).

Fixed in SVN. I'm going to push to Linus aswell.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



