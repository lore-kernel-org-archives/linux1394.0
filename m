Subject: Re: Persistent devices using nodemgr with driver support
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040214144201.GB594@phunnypharm.org>
References: <20040214144201.GB594@phunnypharm.org>
Message-Id: <1076789037.3848.110.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 12:07:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2004-02-14 at 06:42, Ben Collins wrote:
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

Would this limbo host be able to support more than 62 detached devices? 
I think that it would have to support 62 times the number of physical
hosts in the system.  Either that, or you would have to have one limbo
host for each physical host.

> 
> The drivers would need to support some sort of recognition that the
> device is not valid, but still retain backend info for it. An example
> would be sbp2 supporting the disconnection of a hard disk that is still
> mounted. It would block scsi requests for the device until it was
> reattached. I would also like to see it support the device moving from
> one host to another. Part of this will mean I will go against my
> decision and make sbp2 allocate a host for each device like usb does. I
> hate this, but it would also fix some race conditition we currently have
> in sbp2 (the scsi layer is not really setup well to allow what we are
> doing in sbp2, and no one else uses it like we do, which I think is sad,
> since it should be used that way).

Would it be possible for the sbp2 driver to aggregate all the 1394 hosts
(including your limbo host) into one SCSI host that is presented to the
SCSI layer?  If that's possible, then have sbp2 assign SCSI ID numbers
according to the GUIDs of the attached SBP-2 devices regardless of where
the SBP-2 devices are physically attached.  With the SCSI ID assigned to
the GUID, when the SBP-2 device is moved from one 1394 host to a
different 1394 host, the SCSI layer won't see any change.

> 
> Anyway, just fishing for comments.




