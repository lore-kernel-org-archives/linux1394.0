From: Ben Collins <bcollins@debian.org>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-ID: <20030518171828.GH7136@phunnypharm.org>
References: <20030517220248.4c40f965.billfink@mindspring.com> <20030517225549.A5710@morpheus> <20030518002432.1b397d70.billfink@mindspring.com> <20030518045840.A8450@morpheus> <20030518125224.259143d3.billfink@mindspring.com> <20030518164839.GG7136@phunnypharm.org> <20030518135311.39691e18.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030518135311.39691e18.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 11:01:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: dmaas@maasdigital.com, linux1394-devel@lists.sourceforge.net

On Sun, May 18, 2003 at 01:53:11PM -0400, Bill Fink wrote:
> Hi Ben,
> 
> On Sun, 18 May 2003, Ben Collins wrote:
> 
> > > > If that looks OK, would you mind doing a binary search in our SVN
> > > > repository to find exactly which revision broke the code?
> > > > i.e. download the rev half-way between known-good and known-bad
> > > > points, see if it works, and keep cutting down until you locate two
> > > > successive revs where one works and one doesn't. (if you'd like more
> > > > detailed instructions, let me know).
> > > 
> > > So I guess I'll need an svn client for that.  It would help if
> > > you could tell me the svn commands I would need to check out specific
> > > versions or dates of the ieee1394 code.  The only version I could
> > > find for the working code is that it has ohci1394 rev 578.
> > 
> > There's a link on our website (www.linux1394.org) that tells you how to
> > access the SVN repo.
> 
> I tried to use the PPC binary and it just segfaults.
> 
> The page also doesn't describe how to get the linux-2.4 branch.
> 
> Would this be the correct command to access rev 530 of the linux-2.4
> branch?
> 
> svn checkout -r 530 svn://svn.linux1394.org/ieee1394/branches/linux-2.4 ieee1394-530

I would just do the checkout, and then you can do things like "svn up -r 530"

Also, you missed the part where you can go to the viewcvs interface and
download a tarball.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



