From: Ben Collins <bcollins@debian.org>
Subject: Re: cold plugged drives and sbp2 login timeouts
Message-ID: <20031017131224.GK866@phunnypharm.org>
References: <20031016053359.GA989@codepoet.org> <1066360493.2922.63.camel@kino.dennedy.org> <20031017032621.GA18336@codepoet.org> <20031017034209.GA18658@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20031017034209.GA18658@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 17 06:16:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Andersen <andersen@codepoet.org>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> I suppose an easy way to check if this is a simple race
> would be for me to add a long sleep to sbp2_module_init()

Or disable hotplug and wait till the bus is settled before loading sbp2.

I'm wondering if the logic in the nodemgr probes for drivers of devices
while it is doing the bus scan. If so, I think we need to change that so
that it occurs afterwards.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



