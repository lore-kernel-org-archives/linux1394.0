Message-ID: <4C1536C7.2070400@s5r6.in-berlin.de>
Date: Sun, 13 Jun 2010 21:51:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-cdev extensions: broadcast writes permission, PHY packets,
	get_request_info, and more
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
In-Reply-To: <4BF10F08.20204@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>, Jay Fenlason <fenlason@redhat.com>

Hi all,

I would like to hear about the various other issues that have been
brought up about firewire-core's userspace interface recently:


1.) Broadcast write transactions

Clemens wants to write to IEEE 1212 core registers and IEEE 1394
bus-dependent registers for bus management reasons.  IMO we shouldn't
allow random users to do that.  Clemens suggested to use POSIX
capabilities, particularly CAP_SYS_RAWIO, as a pass for write requests
to these registers.
http://marc.info/?l=linux1394-devel&m=127591085804780

The current /dev/fw* security mechanisms do not make use of POSIX
capabilities yet (only of file ownership or ACLs, based on the types of
units found on nodes).  As another mechanism or policy that is already
in use, the add_descriptor ioctl which modifies all local nodes'
Configuration ROM is restricted to openers of a local node's device file.

So how about this:

  - In the general case, keep restricting broadcast write requests to
    addresses past the Configuration ROM (i.e. >= 0xfffff0000800 a.k.a.
    initial units space) or even raise the bar to >= 0xfffff0010000,
    i.e. initial units space minus IEEE 1394 bus-dependent registers
    such as 61883 plug registers and 61883 FCP registers.

  - Allow broadcast write requests to all CSRs, i.e. >=0xfffff0000000
    (or maybe even to the entire address space) in case of an opener of
    a local node's device file.

A reason to treat an opener of a local device file specially would be
the assumption that this owner was given permission to control the
FireWire bus in more advanced ways, or IOW to let the local node perform
some special role on the bus.

File ownership and file access permissions are arguably more obvious to
administer than POSIX capabilities.  OTOH one could say that the use
cases of FireWire I/O that appear to require special privileges are
somewhat obscure themselves, so that it doesn't matter much that the
means to administer POSIX capabilities are rather obscure.


2.) Bus resets

We need to improve ioctl-initiated bus resets to observe 2 seconds grace
period and have them preceded by a PHY config packet with the current
gap count (if it is less than 63), as recommended in 1394:2008 (8.2.1).
 Without a grace period, progress with SBP-2 logins, isochronous
resource allocations etc. cannot be guaranteed, and isochronous I/O (and
in case of bus reset storm also asynchronous I/O) may become unreliable.

The generation of a bus reset after modification of the configuration
ROM (triggered from within card->driver->set_config_rom) should be
changed to observe this grace period too.

Hence, this is not an issue for core-cdev.c but rather core-card.c, but
it obviously has effect on firewire-cdev userspace clients.  Their
current ability to generate bus resets at any frequency is against the
per-device concept of the userspace interface.

A pro pos:  We also allow the generation of long bus resets,
alternatively to short resets.  Long resets are more disruptive to
isochronous streams.  Should we restrict long resets?  OTOH, even if the
client requested a short reset, it will degrade to a long reset if a
1394-1995 PHY is present on the bus.


3.) PHY packets

3.a) Transmission of PHY packets

Sebastian wants to be able to transmit PHY Config packets for bus
management reasons.  Since a malformed PHY Config packet (too low gap
count) will cause a DoS in communications with nodes that a client may
not have a permission to access, we either need to disallow the T flag
in PHY Config packets (i.e. filter per packet content) or need to
restrict the generation of PHY config packets.

For the latter, the alternatives POSIX capabilities and treating
/dev/fw* of local nodes specially come to mind.

Other PHY packets:

  - SelfIDs should be disallowed since they will invariably show
    wrong data.  Or they have to require some kind of privilege.

  - Link-on packets would not make sense to direct them to nodes
    to which a client has been granted access:  They already have
    their link active.  Furthermore, there is the theoretical
    issue that a bus could go beyond its power budget.  OTOH,
    since it is impossible in practice to check power provision
    and power consumption, the kernel cannot sensibly manage
    link-on but a userspace bus manager could with external
    knowledge of what is present on the bus.  Still, sounds like
    a privilege that should not be granted to processes that
    are for example merely trusted to communicate with a
    camcorder...

  - Ping packets should be OK but make only sense if coupled with
    an implementation of reception of PHY packets.  Furthermore,
    transmit and receive timestamps might be interesting to a
    client which send ping packets.

  - Remote access packets are OK but make only sense together with
    an implementation of reception of PHY packets.

  - Remote reply packets:  Like with selfIDs.

  - Remote command packets must be reserved to privileged
    processes.  A process that has been given right to access
    node A may have the right to terminate accessibility of
    node A (suspend it), but doing so with a remote command
    packet can also terminate connections to or between other
    nodes.

  - Remote confirmation packets:  Like with selfIDs.

  - Resume packets:  Similar as with Link-on packets, though
    resume packets are broadcast, not unicast.

  - Loop test packets:  Should not be sent at all, or at least
    not by random processes.

  - VersaPHY packets:  Do not make sense unless PHY packet reception
    is implemented too.  VersaPHY request packets are likely to be
    addressed to nodes that would normally not be accessible through
    firewire-cdev at all, since they don't have a general Configuration
    ROM.  Furthermore, VersaPHY packets may not only be addressed to
    node IDs but also to labels, and only a VersaPHY driver core could
    keep track of which label pertains to which node, in order to
    enforce a per-node access policy.

To implement transmission of PHY packets, we need a new blocking ioctl
like in the patch which Sebastian posted, or a pair of a non-blocking
ioctl plus a new phy-packet-sent event.  If we want to export hardware
AT timestamps, we would do that as out arguments in a blocking ioctl or
as a datum in the event after a non-blocking ioctl.

So, both blocking and non-blocking behavior can be provided, but
offering them both would certainly be over-engineering.  If the kernel
offers only a non-blocking API, userspace can very easily wrap it up to
a blocking API.  OTOH, one might expect that 99.9% of all the few users
that might want to send PHY packets would want to use a blocking API.
Opinions?

3.b) Reception of PHY packets

I suppose we need a new ioctl that switches on indiscriminate reception
of PHY packets (i.e. reception of PHY packets of any kind, from any
source) for an fd, and a new phy-packet-received event containing both
quadlets of the PHY packet (necessary if this shall also cover VersaPHY
packets) and hardware AR timestamp (in case an application wants to
measure delay between ping packet and corresponding selfID packet).  The
event would also be tied to a generation, but this is implicit in the
order of phy-packet-received events versus fw_cdev_event_bus_reset in
the events queue.

Perhaps the phy-packet-reception-control ioctl should also be able to
switch PHY packet reception off again, though whether a need for that
exists is not quite clear.

Note that I don't see firewire-core ever getting into the business of
filtering incoming PHY packets.  For that, it would basically have to
implement additional transaction layers (a VersaPHY transaction layer,
ping transaction layer, remote access and remote command transaction
layer...).  This needs to be left to userspace.  (If somebody ever
submits a VersaPHY driver core in kernelspace, this can be revisited.)

In face of all these circumstances it would IMO make some sense if both
transmission and reception of PHY packets is going to be tied to
/dev/fd* that represent a local node.

An implementation of PHY packet reception will require changes to
core-cdev.c, core-transaction.c, and ohci.c.


4.) Inbound transactions

4.a) fw_cdev_event_request.tcode

The patch "firewire: expose extended tcode of incoming lock requests to
(userspace) drivers" hasn't been committed yet but will be RSN.  I
should accompany it by a documentation update to firewire.cdev.h though.

4.b) Responses to nodes on a different card than client->device->card

Jay's patch "A third bug for the day" should gain card reference
counting.  I don't think there is a real problem with clients possibly
holding references to a card too long.  Root, as the one who unbinds
drivers from devices or unloads kernel modules, can also kill processes.

4.c) Become able to initiate requests to a former requester

There is Jay's proposed patch for a GET_REQUEST_INFO ioctl,
http://marc.info/?l=linux1394-devel&m=127594636332312
I still want to try how it looks like an event instead of ioctl.


5.) Documentation

I wonder whether firewire-cdev.h wouldn't become easier to read if we
moved all the documentation into a separate file.  The current trend is
to widescreen monitors after all.  OK, people could rotate their
screens...  (There is the argument of documentation being easier to keep
up-to-date if written inline.  But IMO this applies more to "inline at
the implementation", less to "inline at the interface declaration".)

Comments are appreciated.
-- 
Stefan Richter
-=====-==-=- -==- -==-=
http://arcgraph.de/sr/



