Message-ID: <47B9C141.1070108@s5r6.in-berlin.de>
Date: Mon, 18 Feb 2008 18:32:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Device not recognized
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>	<47852FF0.1070609@s5r6.in-berlin.de>	<002201c86f26$b4e6e3d0$1eb4ab70$@com>	<47B57A6A.8020902@s5r6.in-berlin.de>
	<000f01c8720f$18430360$48c90a20$@com>
	<47B968D3.7090002@s5r6.in-berlin.de>
	<003d01c8723f$7bff63a0$73fe2ae0$@com>
In-Reply-To: <003d01c8723f$7bff63a0$73fe2ae0$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> So the following id_table should work, right?
> 
> device_id_table[] = {
> 	{
> 		.match_flags	= IEEE1394_MATCH_MODEL_ID |
> IEEE1394_MATCH_SPECIFIER_ID,
> 		.model_id		= 0x000034,
> 		.specifier_id	= 0x00a02d
> 	},
> 	{}
> }
> 
> (model_id and specifier_id are the ones I found in the unit directory)

Should be fine.  00a02d is by the way the OUI of the 1394 Trade
Association, hence it could be that this device actually implements a
standard protocol.

Which means that perhaps already one of the other ieee1394 highlevel
drivers is being bound to the device before the bus match function looks
at your driver.

Anyway, I recommend that you stick a couple of printk()s into
nodemgr_bus_match() to watch what it is doing, and if it is doing
anything at all in the first place.

> But it doesn't, or I'm perhaps expecting the wrong actions?
> First, we register the highlevel functions (add_host, remove_host, ...).
> These functions are ok (I think, add_host is called at least once (when the
> module is loaded), haven't checked the rest yet). Then, the driver is
> registered. I'm guessing that once this is done, device_probe is called when
> the correct device is detected (according to the id_table), but perhaps this
> is a wrong assumption? In the probe-function, the necessary things are done
> to register my device as a dvb-device, but the function isn't called at all.

So the struct hpsb_highlevel related stuff should be fine.

The struct hpsb_protocol_driver related stuff is easy as well if you
just do it like other drivers, e.g. sbp2.

  - Define an instance of struct ieee1394_device_id.
  - Export it with MODULE_DEVICE_TABLE to get module autoloading
    working.
  - Define an instance of struct hpsb_protocol_driver and refer to
    the ieee1394_device_id in it.  And fill in the other relevant
    fields of course.
  - Call hpsb_register_protocol with it (after having called
    hpsb_register_highlevel with the hpsb_highlevel instance).

But you probably found that out by yourself already, so there must be
another problem, e.g. a different driver being bound to it before yours.

If you got the hpsb_protocol_driver parts right and loaded the module
into the kernel, you should see your driver in
/sys/bus/ieee1394/drivers/.  You will also see all other loaded ieee1394
protocol drivers there.  And when a device is plugged in and a driver
was bound to it, the driver's directory will have a symlink to the
device in it.
-- 
Stefan Richter
-=====-==--- --=- =--=-
http://arcgraph.de/sr/



