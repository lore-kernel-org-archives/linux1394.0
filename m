From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: just found the async write bug
Message-ID: <005c01c27ee2$269ce3c0$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021029002058.GK1521@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 16:36:04 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Sorry about that; I was going from rev 540, which was the last rev I got
working correctly.  This was obviously a bad assumption.

Cheers --kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
> Collins
> Sent: Monday, October 28, 2002 4:21 PM
> To: Kurt Konolige
> Cc: Dan Dennedy; linux1394-devel
> Subject: Re: just found the async write bug
>
>
> > This brings up a disturbing point, though -- if something as
> basic as async
> > write of a quadlet could be broken, and not be noticed for
> several months,
> > is there an adequate testing protocol in place for major
> changes like this?
>
> It hasn't been months or even weeks. It's only been about 10 days. I
> broke the code when I did some rewrites in the core.
>
> Check the diffs/logs from SVN.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




