From: Ben Collins <bcollins@debian.org>
Subject: Re: Linux 2.4 nodemgr's ConfigROM parsing
Message-ID: <20031111021030.GK7904@phunnypharm.org>
References: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 18:43:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, Nov 10, 2003 at 04:53:35PM -0800, Steve Kinneberg wrote:
> Ben,
> I noticed that the Linux 2.4 version of nodemgr_update_node() updates
> ne->generation after it attempts to re-parse the ConfigROMs if they have
> changed.  This is a problem because hpsb_read() (called by
> nodemgr_read_quadlet) fails due to a generation mismatch.
> 
> Since, the linux-2.4 branch is frozen, I've attached a patch for your
> consideration.  If you want, I can commit it myself.  If you decide it
> should not be committed, I'd still like to commit it to the
> config-rom-2.4 branch.

I have a red flag triggering in the back of my mind about this issue and
when ne->generation. If I recall, there's a reason it is where it is,
and it was similar to the problem you are explaining.

Let me check back in the commit logs to see if I can track down my
concern.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



