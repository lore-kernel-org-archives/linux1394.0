Message-ID: <4C1633FB.4020805@ladisch.de>
Date: Mon, 14 Jun 2010 15:51:55 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: broadcast writes permission, PHY packets,
	get_request_info, and more
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C1536C7.2070400@s5r6.in-berlin.de>
In-Reply-To: <4C1536C7.2070400@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Jay Fenlason <fenlason@redhat.com>, linux1394-devel@lists.sourceforge.net, =?UTF-8?B?U2ViYXN0aWFuIFNjaMO8cHBlbA==?= <sebastian.schueppel@etit.tu-chemnitz.de>

Stefan Richter wrote:
> 1.) Broadcast write transactions
> 
> Clemens wants to write to IEEE 1212 core registers and IEEE 1394
> bus-dependent registers for bus management reasons.  IMO we shouldn't
> allow random users to do that.  Clemens suggested to use POSIX
> capabilities, particularly CAP_SYS_RAWIO, as a pass for write requests
> to these registers.
> [...]
> So how about this:
>   - Allow broadcast write requests to all CSRs, i.e. >=0xfffff0000000
>     (or maybe even to the entire address space) in case of an opener of
>     a local node's device file.
> 
> A reason to treat an opener of a local device file specially would be
> the assumption that this owner was given permission to control the
> FireWire bus in more advanced ways, or IOW to let the local node perform
> some special role on the bus.

I've proposed CAP_SYS_RAWIO because I feel that broadcasts are a more
dangerous operation than registering address space or adding config ROM
descriptors, and so deserve more protection.

In other words, bus management is an administrative task, while being
a server (device/gadget) to other nodes on the bus is a more ordinary
task (comparable to a socket server) that should be available to normal
users.

(The question is if any such server actually exists outside a controlled
environment.  Oracle's SBP-2 target has not been ported to Juju, and
there doesn't seem to be any other daemon that would be in widespread
use.)

> File ownership and file access permissions are arguably more obvious to
> administer than POSIX capabilities.

In practice, CAP_SYS_anything often just means "root".  :)

> 2.) Bus resets
> 
> We need to improve ioctl-initiated bus resets to observe 2 seconds grace
> period and have them preceded by a PHY config packet with the current
> gap count (if it is less than 63), as recommended in 1394:2008 (8.2.1).
> Without a grace period, progress with SBP-2 logins, isochronous
> resource allocations etc. cannot be guaranteed, and isochronous I/O (and
> in case of bus reset storm also asynchronous I/O) may become unreliable.

Are there any protocols where a bus reset is required?  Otherwise, it
would be a good idea to restrict bus resets to local node openers (or
whatever the bus manager authorization turns out to be).

> A pro pos:  We also allow the generation of long bus resets,
> alternatively to short resets.  Long resets are more disruptive to
> isochronous streams.  Should we restrict long resets?

Long reset's aren't needed unless there are broken 1394-1995 devices
that cannot cope with short resets.  (But disrupting iso streams is
a feature if you want to test your error handling.  :-)

> 3.) PHY packets
> 
> 3.a) Transmission of PHY packets
> 
> Sebastian wants to be able to transmit PHY Config packets for bus
> management reasons.  Since a malformed PHY Config packet (too low gap
> count) will cause a DoS in communications with nodes that a client may
> not have a permission to access, we either need to disallow the T flag
> in PHY Config packets (i.e. filter per packet content) or need to
> restrict the generation of PHY config packets.
> 
> For the latter, the alternatives POSIX capabilities and treating
> /dev/fw* of local nodes specially come to mind.

For changing the cap count from userspace, being able to disable the
core's gap count logic would be useful.  (Or a separate ioctl/sysfs
file/whatever to set the gap count, so that the kernel could send it
automatically before/after bus resets.)

> Perhaps the phy-packet-reception-control ioctl should also be able to
> switch PHY packet reception off again, though whether a need for that
> exists is not quite clear.

This is similar to the one-context-per-FD situation.


Regards,
Clemens



