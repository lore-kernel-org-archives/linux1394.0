Message-Id: <200403311936.i2VJaWvs015643@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: LaCie 200gb, Fedora Core 1 -- non-standard ROM format (0
 quads), cannot parse
In-Reply-To: <30344.216.47.222.50.1080670862.squirrel@www.microplexus.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 11:37:04 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: William.Ezell@microplexus.net
Cc: linux1394-devel@lists.sourceforge.net

On 30 Mar, William D. Ezell wrote:
> ieee1394: Node removed: ID:BUS[1-00:1023]  GUID[00d04b3c0602ff4e]
> ieee1394: sbp2: Logged out of SBP-2 device

So the drive (or another one?) was already usable, then
disconnected.

> ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
> ieee1394: The root node is not cycle master capable; selecting a new root
> node and resetting...
> ieee1394: ConfigROM quadlet transaction error for node 1-00:1023
> ieee1394: Node changed: 1-00:1023 -> 1-01:1023
> ieee1394: Node changed: 1-01:1023 -> 1-00:1023
> ieee1394: Node 1-00:1023 has non-standard ROM format (0 quads), cannot parse
> ieee1394: Node changed: 1-00:1023 -> 1-01:1023

The base driver tries to determine which kind of device was
connected now. The type of device is encoded in the "config ROM"
which is produced by the drive's bridge logic. If the config ROM
is empty (IOW the drive returns zero data on read requests to the
config ROM area), the Linux drivers simply cannot know what to do
with this device.

An empty config ROM may be caused by incorrect assembly of the
device. In particular, many bridge boards do not recognize a
drive that is jumpered as IDE slave; they do only deal with those
which are jumpered as master. The config ROM is prepared 'on the
fly' by the bridge as soon as a connected drive became ready
(i.e. spun up) and was properly recognized by the bridge.

Another problem that was seen with some drives that feature both
USB and IEEE 1394 connectors, was an inability of the bridge to
automatically switch to 1394 when USB was not used.
-- 
Stefan Richter
-=====-=-=-- --== =====
http://arcgraph.de/sr/




