From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 config rom update patches - take 2
Message-ID: <20040216224130.GA559@phunnypharm.org>
References: <20040125215639.GB585@phunnypharm.org> <1075068210.17529.18.camel@dell.kberg.us> <20040201193723.GB651@phunnypharm.org> <1075737482.3964.29.camel@dell.kberg.us> <20040202155430.GT651@phunnypharm.org> <1075744977.6592.330.camel@stevek.sncorp.intranet.com> <20040202184033.GA735@phunnypharm.org> <1075875574.3836.3.camel@dell.kberg.us> <20040204130151.GA562@phunnypharm.org> <1076971236.6642.23.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1076971236.6642.23.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 16 14:58:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: , Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> Ben,
> When would you expect it'll get sent to Linus?  I would like to change
> the comment for eth1394 in Kconfig to indicate that 1, it complies with
> RFC 2734 sufficiently to communication with other operating systems, and
> 2, it is not compatible with the eth1394 driver in older versions of the
> Linux kernel (i.e., versions prior to 2.6.3).  It'll still be labeled
> experimental as it has a lot of new stuff not found in Linus's kernel,
> and MCAP isn't implemented yet.

I wont sync with Linus again until after 2.6.3. So go ahead and make
your changes.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



