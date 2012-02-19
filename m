Date: Sun, 19 Feb 2012 21:38:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Small fixes, take two.
Message-ID: <20120219213801.618d91c2@stein>
In-Reply-To: <20120219195928.GJ1261@sliepen.org>
References: <20120219161451.26391422@stein> <20120219165722.GH1261@sliepen.org>
	<20120219180050.GJ8347@sliepen.org> <20120219201156.5e24687c@stein>
	<20120219195928.GJ1261@sliepen.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Guus Sliepen <guus@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 19 Guus Sliepen wrote:
> On Sun, Feb 19, 2012 at 08:11:56PM +0100, Stefan Richter wrote:
> 
> > > One of them (unchecked return value of read()) was already fixed.
> > 
> > Shouldn't an if (len < 0) return -1; still be added?
> 
> I don't know. handle_inotify() calls process_inotify_event(), which returns 0
> in some error conditions. I guess it depends on what errors can happen...
> EAGAIN/EINTR can be ignored perhaps, others could be considered fatal. But
> would it ever happen that the inotify fd itself goes bad?

Probably only in situations which the application couldn't sensibly handle
anyway.
-- 
Stefan Richter
-=====-===-- --=- =--==
http://arcgraph.de/sr/



