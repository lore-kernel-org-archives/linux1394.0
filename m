From: Ben Collins <bcollins@debian.org>
Subject: Status of *.linux1394.org
Message-ID: <20021216154833.GS504@hopper.phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 16 07:50:07 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm sure some of you have noticed some serious issues accessing the
website and repository.

For some reason, the repository was causing me to run db_recover every
few days, so I upgraded the SVN software. That left viewcvs broken,
which I didn't consider important, so it has taken a few days to get
fixed (all is working now).

The site was also inaccessible for quite some time from Friday till
today. Blame Verizon. The T1 this is hosted on was connected to a bad
DS3. I heard lots of bullshit like "we have escalated this to level
3/4/5", but what it came down to was broken equipment and Verizon's
inability to pinpoint it quickly.

Sorry for the inconvenience, but it looks like we have smooth sailing
for awhile.

Also, I am in the middle of installing SVN's new standalone server.
Pretty much the same idea as cvspserver. Doesn't require apache like our
current server. The svnserve will eventually handle our anonymous
connections and we will be using ssh+svnserve tunnel for all of us
authenticated types.

The only holdup I have for the anon connections is getting some clients
built with that capability.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



