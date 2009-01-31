Message-ID: <49844763.8020700@s5r6.in-berlin.de>
Date: Sat, 31 Jan 2009 13:43:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: strange S400A performance results with LaCie Little Disk
References: <49843C9C.4080708@s5r6.in-berlin.de>
In-Reply-To: <49843C9C.4080708@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> With ohci1394 + ieee1394 + sbp2:
> # dd if=/dev/sdd of=/dev/null
> ^C
> ...
> 2800599040 bytes (2.8 GB) copied, 69.358 s, 40.4 MB/s
...
> With firewire-ohci + firewire-core + firewire-sbp2 (and thus gap count 5
> due to a single cable hop) I get 38.5...39 MB/s out of the dd read test.
> Same with ohci1394 + ieee1394 + sbp2 after setting the gap count to 5,
> by sending a PHY config packet with firecontrol.  When I then set the
> gap count to 63 again by sending a PHY packet, dd is at the expected ~25
> MB/s.  When I then force a bus reset with firecontrol, dd is back at ~40
> MB/s.  gscanbus shows gap count 63 in the self ID info.

Furthermore, if another disk is plugged into the bus (resulting in two
bus resets and the need to re-login into the Little Disk, i.e. reconnect
is not enough), dd get ~25 MB/s. If the other device is plugged out
again, the result goes back to ~40 MB/s.

If a hub without link layer, or a hub with mistakenly enabled "link
active" bit, or an IIDC camera is plugged in, the dd result stays at
about 39 MB/s.

At one occasion, notably when the IIDC camera was plugged in behind the
Little Disk, gscanbus actually showed gap count = 1 at the host and the
disk but 63 at the camera.  Also, when only the disk is present on the
bus, gscanbus first shows gap count 63 but --- after forcing a bus reset
with gscanbus and thus getting fresh new self IDs, it shows gap count 1
in both nodes.

The Little Disk's bus info block says that the disk is not IRM capable
let alone bus manager capable.

> Looks like this disk's PHY doesn't conform to 1394a.

Turns out its /bus management layer/ doesn't quite conform to the spec,
since it obviously sends a PHY config packet without claiming IRM
capability.  It also is Doing It Wrong --- it does not reset the bus
once after sending the PHY packet, resulting in uneven gap counts when I
plugged the camera in.
-- 
Stefan Richter
-=====-==--= ---= =====
http://arcgraph.de/sr/



