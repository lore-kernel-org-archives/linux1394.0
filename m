From: Ben Collins <bcollins@debian.org>
Subject: Re: SVN devel access
Message-ID: <20040131160841.GC6245@phunnypharm.org>
References: <1075390491.22545.115.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1075390491.22545.115.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 31 08:15:56 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Jan 29, 2004 at 10:34:51AM -0500, Dan Dennedy wrote:
> Is anyone else getting authenticated access to svn since svn+ssh
> protocol was dropped and we sent passwords to Ben? If so, how do I tell
> svn to authenticate me instead of anonymous?

You just do a normal checkout, and then when you attempt a write
operation (like a commit), it will ask for a password. If the username
is not correct by default, just hit enter, and it will ask for the
username/passwd again.

That will only happen once, and then it caches the username/passwd in
the local repo.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



