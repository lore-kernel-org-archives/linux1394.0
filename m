From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031026221408.GD7904@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310230136.22824.adq_dvb@lidskialf.net> <200310261655.00647.adq_dvb@lidskialf.net> <200310261740.42958.adq_dvb@lidskialf.net> <20031026190857.GC7904@phunnypharm.org> <1067198078.1808.1.camel@Wizard.knechthome.com>
Mime-Version: 1.0
In-Reply-To: <1067198078.1808.1.camel@Wizard.knechthome.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 26 14:31:23 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: Andrew de Quincey <adq_dvb@lidskialf.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, Oct 26, 2003 at 11:54:38AM -0800, Mark Knecht wrote:
> On Sun, 2003-10-26 at 11:08, Ben Collins wrote:
> 
> > Further proof to blame the nForce. Let me see if I can get some info
> > about this from my nVidia contact.
> 
> But he said that dual-booted on the same machine it worked fine under
> Windows XP. Why do we think it's the nForce OHCI controller if it works
> correctly under Windows?

That doesn't mean that the nForce drivers under XP don't compensate for
this problem...it doesn't mean that the XP ohci1394 driver doesn't have
a workaround. We already know of one workaround we've had to do just for
nForce.

He also said that things work differently under Linux based on how the
iPod handles the power-on of the machine, before Linux even boots. That
correlation tells me that the nForce ohci chipset isn't doing something
that we normally expect ohci chips to do at initialization.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



