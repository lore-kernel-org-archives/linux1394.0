Subject: Re: Fw: [PROBLEM] 2.6.1-mm4 ohci1394 oops
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040118161051.GC473@phunnypharm.org>
References: <20040116152441.5c73a6e7.akpm@osdl.org>
	 <1074296690.11355.4.camel@paragon.slim>
	 <20040116230459.GH1159@phunnypharm.org>
	 <1074333271.10071.4.camel@paragon.slim>
	 <20040117144855.GB611@phunnypharm.org>
	 <20040117165712.GG611@phunnypharm.org>
	 <1074366031.10549.3.camel@paragon.slim>
	 <20040118161051.GC473@phunnypharm.org>
Message-Id: <1074456977.9064.2.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 18 12:14:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Sun, 2004-01-18 at 17:10, Ben Collins wrote:
> On Sat, Jan 17, 2004 at 08:00:32PM +0100, Jurgen Kramer wrote:
> > On Sat, 2004-01-17 at 17:57, Ben Collins wrote:
> > > On Sat, Jan 17, 2004 at 09:48:55AM -0500, Ben Collins wrote:
> > > > > I have currently attached 3 devices to one of the fw controller but they
> > > > > are not seen. If I try gscanbus I get:
> > > > 
> > > > Seems the last commit caused the problem you are seeing. I can atleast
> > > > reproduce this one (I can't reproduce the crashes and lockups other
> > > > people are seeing).
> > > 
> > > Fixed in SVN. I'm going to push to Linus aswell.
> > 
> > It is a bit better now but not as it should be:
> 
> Fixed the last bug. Things should be working for you now if you use
> trunk.
Yes, tried it this morning. Everything works again. Still digging for
the missing SBP-2 device though, but that's another case.

Jurgen





