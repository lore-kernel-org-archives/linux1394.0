Subject: Re: 2.6.12.1 removed EXPORT_SYMBOLs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050625185650.GC30169@phunnypharm.org>
References: <00ec9080f7063d05ad43a695384e265c@gmail.com>
	 <20050625185650.GC30169@phunnypharm.org>
Message-Id: <1119734908.12949.82.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:38:06 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Hani Mustafa <hani.mustafa@gmail.com>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2005-06-25 at 14:56 -0400, Ben Collins wrote:
> Just readd the EXPORT_SYMBOLS for your work. Someone did a cleanup job for
> exported symbols some time back, and a few in ieee1394 got removed because
> we had no users of them in our code.

Actually, hpsb_nodeid_get_entry() was removed from nodemgr.c, but not
nodemgr.h :-/ So, we should re-add the definition now, or remove the
declaration. Which do you think?





