From: Ben Collins <bcollins@debian.org>
Subject: Re: Still EXPERIMENTAL?
Message-ID: <20021021231752.GA536@phunnypharm.org>
References: <20021021223919.GV536@phunnypharm.org> <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com>
Mime-Version: 1.0
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 16:18:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: linux1394-devel@lists.sourceforge.net

> One other point, I know the bus reset stuff is difficult to debug.  I've
> offered this in the past and will offer it again - I have access to a 3A
> analyzer, an old Sony DV cam, and as many LSI SBP-2 bridges as a man could
> ever want.  I'd be glad to compile test patches and feed back the bus
> traces.  Another thing I can do is compare the Linux action to Win2K.
> Although comparisons to Microsoft are flame-fodder, when it comes to 1394,
> they've done a very good job working with the industry to get close to
> something that works.

Thanks for the offer. I'd love you take you up on it, but the
development cycle for something like this is so that it makes it really
non-trivial to do. Once I get coding on something, having to send a
blind patch to someone else and wait 5 minutes to 24 hours for a reply,
is not good at all. Not only does it take so durn long, but you lose
train of thought and have to refigure everything you were thinking the
time before.

As for your bus reset handling, I'll add it to my todo list. Now that
2.5 is getting more solid and less dynamic, I'm in full swing to start
our development turn-up. Now's a good a time as any to do this.

For anyone else, I've conceded that maybe my small world of stableness
with ieee1394 isn't enough to call it stable :)


Ben

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



