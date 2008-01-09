Message-ID: <47852FF0.1070609@s5r6.in-berlin.de>
Date: Wed, 09 Jan 2008 21:34:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to implement ieee1394_bus_type
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>
	<006501c8529e$3ce721f0$b6b565d0$@com>
In-Reply-To: <006501c8529e$3ce721f0$b6b565d0$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> It might be a good idea to change the
> code to userspace while I'm updating anyway. I'll have a look.

Can one of the small example programs which are provided in the
libiec61883 source tarball do something with the device, by any chance?

...
> ieee1394: Speed probe of node 0-00:1023 yields S200

Is S200 correct?

> ieee1394: Node added: ID:BUS[0-00:1023] GUID[001287003400b92]
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023

OK, the host's node ID changed from ffc0 to ffc1, and the newly added
DVB node got node ID ffc0.

> In the devices-directory, next to fw-host0, there are 3 other directories:
> one starting with 464fc0 and 2 starting with 001287 (which is the vendor_id
> according to the old drivers and the rom).

001287 is the organizationally unique identifier (OUI) of Digital
Everywhere Unterhaltungselektronik GmbH.

Directory 001287003400b92 belongs to the node, and the other 001287*
directory should be 001287003400b92-0 which would be the first (and
only) unit directory discovered in the node's root directory.  BTW,
there are also symlinks in /sys/class/ieee1394/ which point to unit
directory devices (and in /sys/class/ieee11394_node/ which point to node
devices).

If the unit directory which was apparently found describes the DVB
functionality of the node, then the instance of struct device which
nodemgr created for this unit directory should be the one to which your
driver will be bound (subject to proper device--driver matching).  Are
there any useful IDs in the unit directory which can be used for driver
matching?
-- 
Stefan Richter
-=====-==--- ---= -=--=
http://arcgraph.de/sr/



