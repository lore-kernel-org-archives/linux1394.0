From: Ben Collins <bcollins@debian.org>
Subject: Persistent devices using nodemgr with driver support
Message-ID: <20040214144201.GB594@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 06:55:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I want to try to implement a way for device nodes to stay persistent
after being disconnected, including ways for the drivers to support
staying bound to such devices.

This will rely heavily on some driver layer stuff. What I was thinking
of was a "limbo" host where nodes can be attached to instead of being
deleted. This limbo host would be registered with the driver layer so
cleanup would be handled more easily. The nodes would still show up in
sysfs, and we could add an attribute file called "destroy" so that users
could force deleting of stale entries (this also reminds me that I want
to write a userspace app that makes use of some of the data we have in
sysfs).

The drivers would need to support some sort of recognition that the
device is not valid, but still retain backend info for it. An example
would be sbp2 supporting the disconnection of a hard disk that is still
mounted. It would block scsi requests for the device until it was
reattached. I would also like to see it support the device moving from
one host to another. Part of this will mean I will go against my
decision and make sbp2 allocate a host for each device like usb does. I
hate this, but it would also fix some race conditition we currently have
in sbp2 (the scsi layer is not really setup well to allow what we are
doing in sbp2, and no one else uses it like we do, which I think is sad,
since it should be used that way).

Anyway, just fishing for comments.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



