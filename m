Message-ID: <20030730175442.26642.qmail@web10003.mail.yahoo.com>
From: id ol <idol4232003@yahoo.com>
Subject: Re: Linux 1394 on PPC
In-Reply-To: <20030725011432.GS1512@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 30 10:55:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

ok this may sound stupid.  i am not familiar at all
with the kernel internals, but to those who are, could
you give me some hints on any "buffers" (if any) that
are used in the driver (block device, sbp2, etc.) that
i could somehow keep track of during these
transactions.  the problem probably is not in the
driver but it would sure help me understand how these
things work.  thanx!



--- Ben Collins <bcollins@debian.org> wrote:
> On Thu, Jul 24, 2003 at 05:29:00PM -0700, id ol
> wrote:
> > Thanks for the reply.  It doesn't seem like an
> endian
> > problem to me coz the corruption seem to happen in
> 4k
> > blocks...meaning certain sections should be
> somewhere
> > else in the file.  Anyway, I'll try to get the
> latest
> > sources...
> 
> What filesystem?
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/


__________________________________
Do you Yahoo!?
Yahoo! SiteBuilder - Free, easy-to-use web site design software
http://sitebuilder.yahoo.com



