From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 device management(?) messed up in trunk
Message-ID: <20040127205133.GR532@phunnypharm.org>
References: <200401262311.i0QNBWJP031287@einhorn.in-berlin.de> <20040127000108.GI532@phunnypharm.org> <1075236698.8658.24.camel@paragon.slim>
Mime-Version: 1.0
In-Reply-To: <1075236698.8658.24.camel@paragon.slim>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 13:04:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, Jan 27, 2004 at 09:51:38PM +0100, Jurgen Kramer wrote:
> On Tue, 2004-01-27 at 01:01, Ben Collins wrote:
> > On Tue, Jan 27, 2004 at 12:14:03AM +0100, Stefan Richter wrote:
> > > This is kernel 2.6.1 (a mandrake contrib kernel because I'm too
> > > lazy to patch the one 3rd party filesystem I like to have by
> > > myself) and the ieee1394 trunk 1108:
> > 
> > This has been fixed for some time. Try 2.6.2-rc2.
> 
> 2.6.2-rc2 was just released yesterday ;-) But anyway I gave RC2 a try.
> Unfortunately it doesn't work for me :-( :

Ah, there is still an outstanding issue with multiple SBP-2 devices
attached. I need to track that down this weekend.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



