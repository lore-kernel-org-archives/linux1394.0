From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 config rom update patches - take 2
Message-ID: <20040204130151.GA562@phunnypharm.org>
References: <20040114172907.GA486@phunnypharm.org> <1075062046.17529.16.camel@dell.kberg.us> <20040125215639.GB585@phunnypharm.org> <1075068210.17529.18.camel@dell.kberg.us> <20040201193723.GB651@phunnypharm.org> <1075737482.3964.29.camel@dell.kberg.us> <20040202155430.GT651@phunnypharm.org> <1075744977.6592.330.camel@stevek.sncorp.intranet.com> <20040202184033.GA735@phunnypharm.org> <1075875574.3836.3.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1075875574.3836.3.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  4 05:14:12 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, Feb 03, 2004 at 10:19:35PM -0800, Steve Kinneberg wrote:
> On Mon, 2004-02-02 at 10:40, Ben Collins wrote:
> > > Is your sbp2 device one of those with unit-dirs in unit-dirs?  Does the
> > > attached test program see all the unit-dirs?  Compile it with a recent
> > > csr1212.[ch] and link it against libraw1394.
> > 
> > Here's the output. Had to modify it a little since it didn't really work
> > as-is with multiple cards (attached modified version). Once you
> > raw1394_set_port(), the "if" goes into a "connected" state, and as such
> > wont allow any further raw1394_set_port() calls.
> 
> Ben,
> Try revision 1120.  I was able to find reproduce the problem you were
> seeing and fixed it for what I have to test with at least.  I still need
> to look at the fw_attr_td() macro, but that shouldn't prevent usage of
> SBP2 devices.

Yep, that works for me now. I also fixed the kv attributes. It was a bug
in the checks on whether to add them or not (the old flags didn't apply,
and were never set). So the ne and ud *_kv attributes are visible and
appear to produce correct info.

I'm going to push this to Andrew Morton's tree (the -mm line of changes
for 2.6) so it can get some testing before it goes to Linus.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



