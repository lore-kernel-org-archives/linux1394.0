Subject: Re: Persistent devices using nodemgr with driver support
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <402F6518.60408@bitplanet.net>
References: <20040214144201.GB594@phunnypharm.org>
	 <402F6518.60408@bitplanet.net>
Message-Id: <1076866075.3848.468.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 09:32:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

On Sun, 2004-02-15 at 04:24, Kristian H��gsberg wrote:
> Ben Collins wrote:
> > I want to try to implement a way for device nodes to stay persistent
> > after being disconnected, including ways for the drivers to support
> > staying bound to such devices.
> > 
> > This will rely heavily on some driver layer stuff. What I was thinking
> > of was a "limbo" host where nodes can be attached to instead of being
> > deleted. This limbo host would be registered with the driver layer so
> > cleanup would be handled more easily. The nodes would still show up in
> > sysfs, and we could add an attribute file called "destroy" so that users
> > could force deleting of stale entries (this also reminds me that I want
> > to write a userspace app that makes use of some of the data we have in
> > sysfs).
> 
> Maybe this should be an option for the highlevel drivers: they could 
> tell nodemgr to keep a device even if it gets disconnected.  For 
> example, the sbp2 would do this, but if you plug in a DV-camera and 
> nobody is interested in it, there's no reason to keep it in limbo when 
> it is unplugged.

I second this suggestion.  The eth1394 driver will not care about nodes
in limbo.  In fact, eth1394 will probably want to not be aware of the
limbo host at all, much less nodes that are attached to it.  The IP
stack will handle remote hosts being disconnected itself.

> 
> As for the limbo host, maybe it should be special cased in raw1394 so 
> you can't connect to it from userspace - a host with only non-existent 
> devices would be useless for userspace.

Actually, I don't think any high level driver, user space or kernel
space, should initiate a connection with nodes on the limbo host. 
However, I do think that user space should be allowed to choose if they
want to keep the connection if a node goes into limbo, just as kernel
space drivers should get the choice.

Steve





