From: Ben Collins <bcollins@debian.org>
Subject: Re: Persistent devices using nodemgr with driver support
Message-ID: <20040215221148.GA2515@phunnypharm.org>
References: <20040214144201.GB594@phunnypharm.org> <1076789037.3848.110.camel@dell.kberg.us> <1076860660.1803.2.camel@Wizard.knechthome.com> <402F9CAB.4080901@bitplanet.net> <1076874978.2362.66.camel@Wizard.knechthome.com>
Mime-Version: 1.0
In-Reply-To: <1076874978.2362.66.camel@Wizard.knechthome.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 14:27:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: Kristian H?gsberg <krh@bitplanet.net>, , Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> I think I'm just not clear what you all are trying to accomplish. What's
> the real problem you're trying to solve?

First and foremost, the idea is to keep from doing more bus scanning
than needed. One would think that generally people have a finite number
of devices, but generally plug and unplug them at random intervals. Then
there's those that have a large network of devices, and they may have a
need to plug and unplug large portions of that bus. This saves a lot of
bus scanning again.

Initially none of the drivers will support remaining bound to a device
that is unplugged, but the nodemgr will always keep the device in it's
limbo state (just unbinding the driver if needed). We'll have to see if
it's possible to later implement support per-driver for staying bound to
limbo'd nodes.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



