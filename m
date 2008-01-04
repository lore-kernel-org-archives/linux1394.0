Message-ID: <477E4F2F.4020804@s5r6.in-berlin.de>
Date: Fri, 04 Jan 2008 16:22:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to implement ieee1394_bus_type
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>
	<004801c84ed4$6dbec030$493c4090$@com>
In-Reply-To: <004801c84ed4$6dbec030$493c4090$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> I removed the bus-reference because Linux does this for me, if I understood
> it right.

Which Linux version do you use?

> On initialisation of the module, the following functions are called for
> registration:
> hpsb_register_highlevel(&device_highlevel); (to register functions as
> add_host, remove_host, etc...)
> hpsb_register_protocol(&prot_driver);

OK.  After that, your driver should show up in
/sys/bus/ieee1394/drivers/ as soon as you loaded the module.

> But apparently, for some reason, device_probe is never called (but I think
> it's necessary for registration).

When a device is plugged in, ieee1394's nodemgr reads its config ROM and
creates struct device instances for the node and for all unit
directories found on the node.  You should find these device instances
in /sys/bus/ieee1394/devices/.

The driver core then calls the ieee1394_bus_type's .match() method on
all new devices --- one call after another for each device and for each
driver which belongs to the ieee1394_bus_type, until .match() returns 1
== "device and driver match, bind this driver to the device".  The
.match() method in mainline Linux ignores all devices which belong to
nodes, i.e. no drivers can be bound to nodes.  When the match method is
called for a device which belongs to a unit directory, then .match()
looks into the driver's id_table and compares ROM entries like Specifier
ID or Version from the device's unit directory contents with those in
the id_table.  See the definition of nodemgr_bus_match().

(This means, the device for which you want to write the driver has to
have at least one unit directory in its config ROM with some values in
it against which your driver can be matched by means of the id_table.
If your device doesn't have a unit directory, or maybe doesn't even have
a regular config ROM, then you need to extend the nodemgr for that or
you need to write your own bus scanning and struct device managing code,
bypassing that in nodemgr.)

As soon as there was a match, the driver core binds the driver to the
instance of struct device and calls the driver's probe method.

Note, the ieee1394 driver has two module parameters which would prevent
the ROM scanning or the automatic driver attachment if you switch these
parameters to values other the default values:
  - disable_nodemgr: leave this 0, otherwise the nodemgr wouldn't run),
  - ignore_drivers: leave this 0, otherwise the .match() method would
    skip newly added unit directory devices).
-- 
Stefan Richter
-=====-==--- ---= --=--
http://arcgraph.de/sr/



