From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bugme-new] [Bug 2493] New: hard freeze on heavy load with external firewire hard drive
Message-ID: <20040412195049.GX1947@phunnypharm.org>
References: <20040411122134.30858beb.akpm@osdl.org> <20040411191637.GT1947@phunnypharm.org> <20040411124250.3cc344dd.akpm@osdl.org> <1081799090.2213.4.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1081799090.2213.4.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 12 13:13:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Konrath <ben@bagu.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, thomas@undata.org

> Unable to handle kernel paging request at virtual address 00100104

Yeah, this was a list corruption problem that was fixed with stuff
that's in the -mm tree.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



