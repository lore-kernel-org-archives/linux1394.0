From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>
	<004801c84ed4$6dbec030$493c4090$@com>
	<477E4F2F.4020804@s5r6.in-berlin.de>
	<009601c84f1a$386b9de0$a942d9a0$@com>
	<477EB3C5.4030004@s5r6.in-berlin.de>
In-Reply-To: <477EB3C5.4030004@s5r6.in-berlin.de>
Subject: RE: How to implement ieee1394_bus_type
Date: Wed, 9 Jan 2008 10:01:35 +0100
Message-ID: <006501c8529e$3ce721f0$b6b565d0$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

Yes, still alive, but little time to spend on the driver last few days.

Also (don't think I mentioned this), I'm updating old existing code of a
DVB-device connected via firewire. The old code should give basic
functionality (FTA), and it should be expanded (encrypted channels etc...).
However, the code was written for kernel 2.6.6, so there's quite some
updating to be done before even basic functionality works. I think the code
is updated to the new DVB-API from linuxtv.org, but now there's the initial
device-registration that goes wrong. It might be a good idea to change the
code to userspace while I'm updating anyway. I'll have a look.


The dmesg-messages when I plug-in the device:

Driver host_reset (nodeid = 0xffc1, hosts active = 2)
ieee1394: Speed probe of node 0-00:1023 yields S200
ieee1394: Node added: ID:BUS[0-00:1023] GUID[001287003400b92]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023

In the devices-directory, next to fw-host0, there are 3 other directories:
one starting with 464fc0 and 2 starting with 001287 (which is the vendor_id
according to the old drivers and the rom).

gscanbus is able to read the rom, so there's definitely a rom present in the
device, and it shows ohci1394 and my device.
node_count and nodes_active are both 2 and disable_nodemgr and
ignore_drivers are set to the correct value.


Greetings,
Ben

-----Original Message-----
From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de] 
Sent: 04 January 2008 23:32
To: Ben Backx
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: How to implement ieee1394_bus_type

Ben Backx wrote:
> I'm using Ubuntu 7.10, kernel 2.6.22-14.

Then you don't need to provide prot_driver.driver.name and
prot_driver.driver.bus.
http://lxr.linux.no/linux+v2.6.22/drivers/ieee1394/nodemgr.c#L1219

A pro pos, I suppose you already had a look at how the other high-level
drivers (dv1394, eth1394, raw1394, sbp2, video1394) interface with the
mid layer?  E.g. their instances of struct hpsb_protocol_driver:
http://lxr.linux.no/linux+v2.6.22/+ident=9835067

> After loading the driver, it is visible in /sys/bus/ieee1394/drivers/

Good.

> But there are no instances in /sys/bus/ieee1394/devices/ (at least, none
> that seem to be instances of my driver)

Regardless of the presence of your driver, there should be entries of
the device, as mentioned.  But such entries (one for the node, others
for each unit directorie in the root directory of the node's config ROM)
will only be there if
  - the device has a config ROM in general ROM format,
  - nodemgr succeeds to fetch and parse the ROM.

Are there dmesg messages from ieee1394 when you plug the device in?
Also check
/sys/bus/ieee1394/devices/fw-host0/node_count
/sys/bus/ieee1394/devices/fw-host0/nodes_active
For more diagnostics, you can compile the kernel with the "Excessive
debugging output" option in the IEEE 1394 menu, i.e. with
CONFIG_IEEE1394_VERBOSEDEBUG=Y.

> I guess there's something wrong with the id_table, I'll check with the
> manufacturer of the device if those id's are correct.

You can also have a look into the config ROM using firecontrol or gscanbus.

...
>>   - disable_nodemgr: leave this 0, otherwise the nodemgr wouldn't run),
>>   - ignore_drivers: leave this 0, otherwise the .match() method would
>>     skip newly added unit directory devices).
> 
> I didn't mess with the ieee1394-driver, so I guess these parameters are
> correct? (is there any way to check this?)

You can check them in /sys/module/ieee1394/parameters/.
-- 
Stefan Richter
-=====-==--- ---= --=--
http://arcgraph.de/sr/




