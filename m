From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.12.1 removed EXPORT_SYMBOLs
Message-ID: <20050625214914.GF30169@phunnypharm.org>
References: <00ec9080f7063d05ad43a695384e265c@gmail.com> <20050625185650.GC30169@phunnypharm.org> <1119734908.12949.82.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1119734908.12949.82.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:50:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Hani Mustafa <hani.mustafa@gmail.com>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Sat, Jun 25, 2005 at 05:28:28PM -0400, Dan Dennedy wrote:
> On Sat, 2005-06-25 at 14:56 -0400, Ben Collins wrote:
> > Just readd the EXPORT_SYMBOLS for your work. Someone did a cleanup job for
> > exported symbols some time back, and a few in ieee1394 got removed because
> > we had no users of them in our code.
> 
> Actually, hpsb_nodeid_get_entry() was removed from nodemgr.c, but not
> nodemgr.h :-/ So, we should re-add the definition now, or remove the
> declaration. Which do you think?

I didn't know it was removed completely. I think it should remain. Some
people just don't understand that some things like this are sort of an
API. Even if it isn't used by the kernel proper, it's still got a purpose.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



