Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040202184033.GA735@phunnypharm.org>
References: <20040114154412.GN507@phunnypharm.org>
	 <1074100987.6574.327.camel@stevek.sncorp.intranet.com>
	 <20040114172907.GA486@phunnypharm.org>
	 <1075062046.17529.16.camel@dell.kberg.us>
	 <20040125215639.GB585@phunnypharm.org>
	 <1075068210.17529.18.camel@dell.kberg.us>
	 <20040201193723.GB651@phunnypharm.org>
	 <1075737482.3964.29.camel@dell.kberg.us>
	 <20040202155430.GT651@phunnypharm.org>
	 <1075744977.6592.330.camel@stevek.sncorp.intranet.com>
	 <20040202184033.GA735@phunnypharm.org>
Message-Id: <1075875574.3836.3.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 22:20:18 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-02 at 10:40, Ben Collins wrote:
> > Is your sbp2 device one of those with unit-dirs in unit-dirs?  Does the
> > attached test program see all the unit-dirs?  Compile it with a recent
> > csr1212.[ch] and link it against libraw1394.
> 
> Here's the output. Had to modify it a little since it didn't really work
> as-is with multiple cards (attached modified version). Once you
> raw1394_set_port(), the "if" goes into a "connected" state, and as such
> wont allow any further raw1394_set_port() calls.

Ben,
Try revision 1120.  I was able to find reproduce the problem you were
seeing and fixed it for what I have to test with at least.  I still need
to look at the fw_attr_td() macro, but that shouldn't prevent usage of
SBP2 devices.





