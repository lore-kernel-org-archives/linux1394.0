Message-ID: <4500AA02.5030507@s5r6.in-berlin.de>
Date: Fri, 08 Sep 2006 01:23:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.18-rc5-mm1 + all hotfixes -- INFO: possible recursive locking
	detected
References: <a44ae5cd0609051037k47d1ad7dsa8276dc0cec416bf@mail.gmail.com>	
	<20060905111306.80398394.akpm@osdl.org>	
	<44FDCEAD.5070905@s5r6.in-berlin.de>	
	<44FE751E.4030505@s5r6.in-berlin.de>	
	<44FEFC68.90201@s5r6.in-berlin.de>
	<a44ae5cd0609071545p26b42432ife69bf7c63d41dd0@mail.gmail.com>
In-Reply-To: <a44ae5cd0609071545p26b42432ife69bf7c63d41dd0@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Miles Lane <miles.lane@gmail.com>
Cc: Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@ubuntu.com>, Herbert Xu <herbert@gondor.apana.org.au>, Greg KH <gregkh@suse.de>, LKML <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Miles Lane wrote:
> I don't have time to do the bisection testing.  If there is a patch
> you'd like me to test against 2.6.18-rc5-mm1+all hotfixes, please let
> me know.  I apologize for not being able to narrow this down further
> for you.

Bisection is probably not necessary anymore. The issue seems to be much
older than -mm's changes to nodemgr. Please apply the patches
    ieee1394: nodemgr: fix rwsem recursion
    ieee1394: nodemgr: grab class.subsys.rwsem in nodemgr_resume_ne
on top of all of -mm. I posted them yesterday but will mail them again.
(linux1394-devel was kept in the dark by SpamCop.) Thanks a lot for your
help.
-- 
Stefan Richter
-=====-=-==- =--= -=---
http://arcgraph.de/sr/



