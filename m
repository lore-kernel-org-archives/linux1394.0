Message-ID: <477EB3C5.4030004@s5r6.in-berlin.de>
Date: Fri, 04 Jan 2008 23:31:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to implement ieee1394_bus_type
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>
	<004801c84ed4$6dbec030$493c4090$@com>
	<477E4F2F.4020804@s5r6.in-berlin.de>
	<009601c84f1a$386b9de0$a942d9a0$@com>
In-Reply-To: <009601c84f1a$386b9de0$a942d9a0$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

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



