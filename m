From: Ben Collins <bcollins@debian.org>
Subject: Re: Persistent devices using nodemgr with driver support
Message-ID: <20040215173427.GA415@phunnypharm.org>
References: <20040214144201.GB594@phunnypharm.org> <402F6518.60408@bitplanet.net> <1076866075.3848.468.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1076866075.3848.468.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 09:49:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Kristian H?gsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

> > Maybe this should be an option for the highlevel drivers: they could 
> > tell nodemgr to keep a device even if it gets disconnected.  For 
> > example, the sbp2 would do this, but if you plug in a DV-camera and 
> > nobody is interested in it, there's no reason to keep it in limbo when 
> > it is unplugged.
> 
> I second this suggestion.  The eth1394 driver will not care about nodes
> in limbo.  In fact, eth1394 will probably want to not be aware of the
> limbo host at all, much less nodes that are attached to it.  The IP
> stack will handle remote hosts being disconnected itself.

Then those drivers just wont have a suspend/resume callback. The nodemgr
will still want to keep those nodes around, even if the drivers don't
care about it.

> > 
> > As for the limbo host, maybe it should be special cased in raw1394 so 
> > you can't connect to it from userspace - a host with only non-existent 
> > devices would be useless for userspace.
> 
> Actually, I don't think any high level driver, user space or kernel
> space, should initiate a connection with nodes on the limbo host. 
> However, I do think that user space should be allowed to choose if they
> want to keep the connection if a node goes into limbo, just as kernel
> space drivers should get the choice.

limbo host is gone, don't worry about it. Nodes will remain attached to
their original host. If the node moves to a new host, then the old entry
for it will be removed and things will be rescanned.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



