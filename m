Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040204130151.GA562@phunnypharm.org>
References: <20040114172907.GA486@phunnypharm.org>
	 <1075062046.17529.16.camel@dell.kberg.us>
	 <20040125215639.GB585@phunnypharm.org>
	 <1075068210.17529.18.camel@dell.kberg.us>
	 <20040201193723.GB651@phunnypharm.org>
	 <1075737482.3964.29.camel@dell.kberg.us>
	 <20040202155430.GT651@phunnypharm.org>
	 <1075744977.6592.330.camel@stevek.sncorp.intranet.com>
	 <20040202184033.GA735@phunnypharm.org>
	 <1075875574.3836.3.camel@dell.kberg.us>
	 <20040204130151.GA562@phunnypharm.org>
Message-Id: <1076971236.6642.23.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 16 14:45:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: , Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-02-04 at 05:01, Ben Collins wrote:
> On Tue, Feb 03, 2004 at 10:19:35PM -0800, Steve Kinneberg wrote:
> > On Mon, 2004-02-02 at 10:40, Ben Collins wrote:
> > > > Is your sbp2 device one of those with unit-dirs in unit-dirs?  Does the
> > > > attached test program see all the unit-dirs?  Compile it with a recent
> > > > csr1212.[ch] and link it against libraw1394.
> > > 
> > > Here's the output. Had to modify it a little since it didn't really work
> > > as-is with multiple cards (attached modified version). Once you
> > > raw1394_set_port(), the "if" goes into a "connected" state, and as such
> > > wont allow any further raw1394_set_port() calls.
> > 
> > Ben,
> > Try revision 1120.  I was able to find reproduce the problem you were
> > seeing and fixed it for what I have to test with at least.  I still need
> > to look at the fw_attr_td() macro, but that shouldn't prevent usage of
> > SBP2 devices.
> 
> Yep, that works for me now. I also fixed the kv attributes. It was a bug
> in the checks on whether to add them or not (the old flags didn't apply,
> and were never set). So the ne and ud *_kv attributes are visible and
> appear to produce correct info.
> 
> I'm going to push this to Andrew Morton's tree (the -mm line of changes
> for 2.6) so it can get some testing before it goes to Linus.

Ben,
When would you expect it'll get sent to Linus?  I would like to change
the comment for eth1394 in Kconfig to indicate that 1, it complies with
RFC 2734 sufficiently to communication with other operating systems, and
2, it is not compatible with the eth1394 driver in older versions of the
Linux kernel (i.e., versions prior to 2.6.3).  It'll still be labeled
experimental as it has a lot of new stuff not found in Linus's kernel,
and MCAP isn't implemented yet.


-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





