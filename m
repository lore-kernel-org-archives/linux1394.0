Message-ID: <477D690B.8040509@s5r6.in-berlin.de>
Date: Fri, 04 Jan 2008 00:00:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to implement ieee1394_bus_type
References: <005901c84e54$20382930$60a87b90$@com>
In-Reply-To: <005901c84e54$20382930$60a87b90$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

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

> -          Is the .match obligatory? If so, what's the use of this function?
> I guess I'll have to implement it myself,

Not necessary; only ieee1394's instance of struct bus_type is used.

> but can't really figure out what it does...

The Linux driver core uses the .match() method to let drivers tell
whether a driver is to be attached to a new device.
-- 
Stefan Richter
-=====-==--- ---= ---==
http://arcgraph.de/sr/



