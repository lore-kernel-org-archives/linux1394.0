From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>	<47852FF0.1070609@s5r6.in-berlin.de>	<002201c86f26$b4e6e3d0$1eb4ab70$@com>
	<47B57A6A.8020902@s5r6.in-berlin.de>
In-Reply-To: <47B57A6A.8020902@s5r6.in-berlin.de>
Subject: RE: Device not recognized
Date: Mon, 18 Feb 2008 10:17:32 +0100
Message-ID: <000f01c8720f$18430360$48c90a20$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Changed to hpsb_register_protocol

Probably a beginners-question, but what exactly is a unit directory?
Is it simply a directory 'belonging' to the device, containing all the info
(like vendor_id etc...)?

In /sys/bus/ieee1394/devices, I have 2 directories corresponding to my
device:
0012870034000b93 and 0012870034000b93-0

The first one (0012870034000b93) only contains vendor_id and nodeid (and
also guid_vendor_id, which is the same as the vendor_id)
The second (0012870034000b93-0) contains model_id and specifier_id.

If I understood it right, this might be a problem: the unit directory
contains other id's then the root directory...


Regards,
Ben

-----Original Message-----
From: linux1394-devel-bounces@lists.sourceforge.net
[mailto:linux1394-devel-bounces@lists.sourceforge.net] On Behalf Of Stefan
Richter
Sent: 15 February 2008 12:42
To: Ben Backx
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: Device not recognized

Ben Backx wrote:
> hpsb_register_highlevel is successful executed on module loading (the own
> add_host function that is 'registered' is called after module loading, so
> this goes fine).
> Then we have __hpsb_register_protocol. There's no error in the logs, so
the
> function is executed successful,

Use hpsb_register_protocol, not __hpsb_register_protocol.  (Although
that should not be the issue here.)

> only there's no connection between my
> firewire-device and the driver.
> When I excecute gscanbus, I get the following Vendor ID: 0x00001287 and
> Model ID: 0x00000034 (both are correct).
> One of the entries in my id_table is:
> {
> 	.match_flags = IEEE1394_MATCH_VENDOR_ID | IEEE1394_MATCH_MODEL_ID,
> 	.vendor_id = 0x001287,
> 	.model_id = 0x34
> }
> 
> This seems all correct, but still my probe-function is never called, which
> means my device is useless :-(

Both vendor_id and model_id have to be immediate values in a unit
directory in order for your driver to be bound to that unit directory.
If for example the unit directory only has a model_id but no vendor_id,
the match function would skip this unit directory --- even if there is a
matching vendor_id in the root directory of the ROM of the device.

Have a look into /sys/bus/ieee1394/devices/????????????????-*/ for all
recognized model_id and vendor_id of all recognized unit directories of
all attached nodes.  Vice versa,
/sys/bus/ieee1394/devices/????????????????/ is the path to attributes of
root directory entries.

You can also sprinkle nodemgr.c with printk()s to find out when it
recognizes which unit directory values and root directory values.

Gscanbus on the other hand shows a mixture of root directory entries and
unit directory entries, so you can't take over everything that gscanbus
is showing as match flags for your driver.

So, have a look into /sys/bus/ieee1394/devices/????????????????-*/ for
which keys really are available for driver matching.  If they don't
suffice to reliably match your driver with the device --- but not with
other devices ---, then we may have to modify nodemgr_bus_match().
-- 
Stefan Richter
-=====-==--- --=- -====
http://arcgraph.de/sr/

-------------------------------------------------------------------------
This SF.net email is sponsored by: Microsoft
Defy all challenges. Microsoft(R) Visual Studio 2008.
http://clk.atdmt.com/MRT/go/vse0120000070mrt/direct/01/
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




