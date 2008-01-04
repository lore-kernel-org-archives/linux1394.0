From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>
	<477D690B.8040509@s5r6.in-berlin.de>
In-Reply-To: <477D690B.8040509@s5r6.in-berlin.de>
Subject: RE: How to implement ieee1394_bus_type
Date: Fri, 4 Jan 2008 14:19:25 +0100
Message-ID: <004801c84ed4$6dbec030$493c4090$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for the answer, it made a lot more clear.
Now I'm only stuck because when I load my driver, everything seems to go
fine, but there doesn't appear a device in /dev
When I have a look at the logs, I also see that the function device_probe
isn't called and I think that's my problem.

I changed prot_driver to:
static struct hpsb_protocol_driver prot_driver = {
	.name		= "devicename",
	.id_table	= device_id_table,
	.update	= device_update,
	.driver	= {
		.name   = "devicename",
		.probe  = device_probe,
		.remove = device_remove,
	},
};

I removed the bus-reference because Linux does this for me, if I understood
it right.
On initialisation of the module, the following functions are called for
registration:
hpsb_register_highlevel(&device_highlevel); (to register functions as
add_host, remove_host, etc...)
hpsb_register_protocol(&prot_driver);

But apparently, for some reason, device_probe is never called (but I think
it's necessary for registration).



-----Original Message-----
From: linux1394-devel-bounces@lists.sourceforge.net
[mailto:linux1394-devel-bounces@lists.sourceforge.net] On Behalf Of Stefan
Richter
Sent: 04 January 2008 00:00
To: Ben Backx
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: How to implement ieee1394_bus_type

Ben Backx wrote:
> I'm using hpsb_register_protocol, so therefore I need a
> hpsb_protocol_driver.
> 
> Fine, let's define that:
> 
> static struct hpsb_protocol_driver prot_driver = {
>                 .name                   = "devicename",
>                 .id_table              = device_id_table,
>                 .update                = device_update,
>  .driver         = {
>                                 .name   = "device",
>                                 .bus    = &ieee1394_bus_type,
>                                 .probe  = device_probe,
>                                 .remove = device_remove,
>                 },
> };
> 
> Now, we still need that ieee1394_bus_type. I've been searching how this
> struct should look, and only found this:
> 
> struct bus_type ieee1394_bus_type = {
> .name = "ieee1394",
> .match = nodemgr_bus_match,
> };

prot_driver.driver.bus should always point to ieee1394_bus_type which is
a variable implemented in nodemgr.c.  In order to be able to refer to
&ieee1394_bus_type, include ieee1394_core.h.

However, the ieee1394 driver in more recent Linux versions fills this
address in for you when you call hpsb_register_protocol().

> 2 questions:
> 
> -          Should I change the name to my device? Or should I use the
> ieee1394 stated there?

You should put the name of the driver into prot_driver.name and
prot_driver.driver.name.  In more recent Linux versions,
hpsb_register_protocol() fills in the latter from the former, i.e. your
driver only fills in prot_driver.name then.

Regarding ieee1394_bus_type.name:  As mentioned, you _don't_ supply an
own instance of struct bus_type, because you point to the ieee1394
module's instance of it.

> -          Is the .match obligatory? If so, what's the use of this
function?
> I guess I'll have to implement it myself,

Not necessary; only ieee1394's instance of struct bus_type is used.

> but can't really figure out what it does...

The Linux driver core uses the .match() method to let drivers tell
whether a driver is to be attached to a new device.
-- 
Stefan Richter
-=====-==--- ---= ---==
http://arcgraph.de/sr/

-------------------------------------------------------------------------
This SF.net email is sponsored by: Microsoft
Defy all challenges. Microsoft(R) Visual Studio 2005.
http://clk.atdmt.com/MRT/go/vse0120000070mrt/direct/01/
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




