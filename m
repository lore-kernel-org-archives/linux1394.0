From: Ben Collins <bcollins@debian.org>
Subject: Re: just found the async write bug
Message-ID: <20021029002058.GK1521@phunnypharm.org>
References: <1035845825.729.47.camel@kino.dennedy.org> <005801c27edb$e661ec70$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <005801c27edb$e661ec70$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 16:22:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

> This brings up a disturbing point, though -- if something as basic as async
> write of a quadlet could be broken, and not be noticed for several months,
> is there an adequate testing protocol in place for major changes like this?

It hasn't been months or even weeks. It's only been about 10 days. I
broke the code when I did some rewrites in the core.

Check the diffs/logs from SVN.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



