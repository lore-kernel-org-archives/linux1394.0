Message-ID: <20030725002900.54680.qmail@web10007.mail.yahoo.com>
From: id ol <idol4232003@yahoo.com>
Subject: Re: Linux 1394 on PPC
In-Reply-To: <20030723005030.GP1991@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 24 17:29:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Thanks for the reply.  It doesn't seem like an endian
problem to me coz the corruption seem to happen in 4k
blocks...meaning certain sections should be somewhere
else in the file.  Anyway, I'll try to get the latest
sources...


--- Ben Collins <bcollins@debian.org> wrote:
> On Tue, Jul 22, 2003 at 03:22:47PM -0700, id ol
> wrote:
> > Hi folks! I'm new to this mailing list. I'm having
> > problems with a 1394 external disk running on a
> > PowerPC machine.  I get data corruption all the
> time. 
> > I am using the 2.4.21 kernel and VIA VT6306
> > controller.  But if I move the setup to an x86
> > machine, everything's ok.
> 
> 
> Try using the current SVN sources for the linux-2.4
> branch, with 2.4.21.
> I can't see this being a PPC or big-endian problem.
> I am using an sbp2
> drive on my UltraSPARC daily.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/


__________________________________
Do you Yahoo!?
Yahoo! SiteBuilder - Free, easy-to-use web site design software
http://sitebuilder.yahoo.com



