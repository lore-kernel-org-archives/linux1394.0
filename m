From: Ben Collins <bcollins@debian.org>
Subject: Re: cold plugged drives and sbp2 login timeouts
Message-ID: <20031023233142.GA554@phunnypharm.org>
References: <20031023195405.GA7925@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20031023195405.GA7925@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 23 19:43:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Andersen <andersen@codepoet.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Oct 23, 2003 at 01:54:05PM -0600, Erik Andersen wrote:
> After running a number of tests, I found that this change to
> nodemgr.c is responsible for the problems I have been seeing.
> 
>     http://www.linux1394.org/viewcvs/ieee1394/trunk/nodemgr.c?r1=953&r2=967
>     "Fix sending of PHY config packet so that a proper root node gets selected."
> 
> Applying this patch, which merely reverts a line from the above
> linked change, makes everything work perfectly for me once again.

The problem is that nodemgr_do_irm_duties() is called after the probe,
and it can in fact cause a bus reset. This isn't really all that great
because when nodemgr_node_probe() runs through, it starts the probe
stuff for all the nodes, which includes sbp2.

You can't just move nodemgr_do_irm_duties() above the probe, because it
needs some info gathered by the probe.

I'm thinking that nodemgr_node_probe() needs to have the hotplug stuff
split off, and moved to a new function that is called after
nodemgr_do_irm_duties(). Give me tonight to work a patch out for this.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



