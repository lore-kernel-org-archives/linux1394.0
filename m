From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030518135311.39691e18.billfink@mindspring.com>
In-Reply-To: <20030518164839.GG7136@phunnypharm.org>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<20030517225549.A5710@morpheus>
	<20030518002432.1b397d70.billfink@mindspring.com>
	<20030518045840.A8450@morpheus>
	<20030518125224.259143d3.billfink@mindspring.com>
	<20030518164839.GG7136@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 10:54:10 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: dmaas@maasdigital.com, linux1394-devel@lists.sourceforge.net

Hi Ben,

On Sun, 18 May 2003, Ben Collins wrote:

> > > If that looks OK, would you mind doing a binary search in our SVN
> > > repository to find exactly which revision broke the code?
> > > i.e. download the rev half-way between known-good and known-bad
> > > points, see if it works, and keep cutting down until you locate two
> > > successive revs where one works and one doesn't. (if you'd like more
> > > detailed instructions, let me know).
> > 
> > So I guess I'll need an svn client for that.  It would help if
> > you could tell me the svn commands I would need to check out specific
> > versions or dates of the ieee1394 code.  The only version I could
> > find for the working code is that it has ohci1394 rev 578.
> 
> There's a link on our website (www.linux1394.org) that tells you how to
> access the SVN repo.

I tried to use the PPC binary and it just segfaults.

The page also doesn't describe how to get the linux-2.4 branch.

Would this be the correct command to access rev 530 of the linux-2.4
branch?

svn checkout -r 530 svn://svn.linux1394.org/ieee1394/branches/linux-2.4 ieee1394-530

						-Thanks

						-Bill



