From: Ben Collins <bcollins@debian.org>
Subject: Re: SCSI Hotplug Patch?
Message-ID: <20030709165944.GS5830@phunnypharm.org>
References: <20030709161126.GP5830@phunnypharm.org> <NDBBLGIKBJENLAMOLFHGMECDCLAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMECDCLAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 11:27:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

> [root@jack2 linux]# pwd
> /usr/src/linux
> [root@jack2 linux]# patch -p1 <../scsi_add_rem.diff
> can't find file to patch at input line 5
> Perhaps you used the wrong -p or --strip option?
> The text leading up to this was:

This patch was created a bit differently. It needs -p0.

> >From what I can see, when I look at the file drivers/scsi/scsi.c I do not
> see any text that says (revision 3226) or anything like that.
> 
> I'll go on studying and see if I can figure out what's wrong.

That's just a rev, and doesn't really mean anything. I tested the patch
against current 2.4.22-pre3, and it applies cleanly.

> > >
> > > I know you folks that do this for a living have this committed
> > to memory,
> > > but I don't, and I'm not sure where to get answers like this. Sorry.
> >
> > That's fine, do ask questions, but don't act like I am doing anything
> > wrong.
> 
> It was never in my mind that you were doing anything wrong. Very sorry. Not
> my intention at all to suggest you were. I don't even see it as I reread
> what I wrote, but if it offended you then I apologize.

You came across as if I was intentionally talking over your head, and I
wasn't. If that's not the case, then accept my appology in return.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



