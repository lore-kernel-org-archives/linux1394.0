Message-ID: <402F6518.60408@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Persistent devices using nodemgr with driver support
References: <20040214144201.GB594@phunnypharm.org>
In-Reply-To: <20040214144201.GB594@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 04:29:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> I want to try to implement a way for device nodes to stay persistent
> after being disconnected, including ways for the drivers to support
> staying bound to such devices.
> 
> This will rely heavily on some driver layer stuff. What I was thinking
> of was a "limbo" host where nodes can be attached to instead of being
> deleted. This limbo host would be registered with the driver layer so
> cleanup would be handled more easily. The nodes would still show up in
> sysfs, and we could add an attribute file called "destroy" so that users
> could force deleting of stale entries (this also reminds me that I want
> to write a userspace app that makes use of some of the data we have in
> sysfs).

Maybe this should be an option for the highlevel drivers: they could 
tell nodemgr to keep a device even if it gets disconnected.  For 
example, the sbp2 would do this, but if you plug in a DV-camera and 
nobody is interested in it, there's no reason to keep it in limbo when 
it is unplugged.

As for the limbo host, maybe it should be special cased in raw1394 so 
you can't connect to it from userspace - a host with only non-existent 
devices would be useless for userspace.

In general it sounds like a good idea, it would be very convenient for 
the sbp2 case.

Kristian



