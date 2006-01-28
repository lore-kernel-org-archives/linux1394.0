Message-ID: <43DB9D7B.4020004@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>	 <1138399669.20521.19.camel@localhost> <43DB5986.1090008@s5r6.in-berlin.de>	 <1138449521.20521.38.camel@localhost> <43DB7080.6070508@s5r6.in-berlin.de> <1138455335.20521.53.camel@localhost>
In-Reply-To: <1138455335.20521.53.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 08:39:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Sat, 2006-01-28 at 14:24 +0100, Stefan Richter wrote:
(not using nodemgr for mem1394)
>> Although I don't think it would be too costly to do, it would indeed 
>> duplicate existing nodemgr functionality.
> 
> Well, it'd mean creating a new bus or something, since I can't plug into
> the ieee1394 bus afaict.

Perhaps you could if ieee1394_bus_type was exported. But the devices you 
had to create would overlap with nodemgr's node entry devices --- 
sematically and WRT functionality. I think ieee1394_bus_type better 
stays internal to nodemgr.

...
> How about this?

Looks cleaner, but still amounts to quite a lot of infrastructure in 
nodemgr.

I suggest you go ahead like you think is best. Once you have a full set 
of working patches to add your driver, I or anybody else who has 
complaints could then try to come up with alternative code for the 
device mamangement part. I think only an actual implementation attempt 
will really reveal the upsides and downsides of alternative approaches.

If mem1394 had to work without nodemgr, it had to
  - watch for host additions and removals,
  - fetch GUIDs after each bus reset (since you want to bind to GUIDs,
    not to node IDs) and check whether nodes were added or went away
by itself. An LDM representation won't be necessary AFAICS, just an 
internal list of nodes. --- No, wait, an LDM representation is necessary 
in order to get hotplug events, or isn't it? This would effectively mean 
we are back at nodemgr. (No hotplug events -> no automatic creation of 
proper device files, right?)

...
> +static int nodemgr_bus_match_ne(struct device * dev, struct device_driver * drv)
> +{
> +	struct node_entry *ne;
> +
> +	ne = container_of(dev, struct node_entry, device);
> +
> +	if (ne->in_limbo)
> +		return 0;
> +	/* do we need something like ud->ignore_driver? */

The question is more about "want" than "need". However, unless you add 
an node_entry.ignore_driver or test nodemgr's global ignore_drivers 
switch in nodemgr_bus_match_ne(), ieee1394's ignore_drivers parameter 
won't be honored by node drivers which is certainly not what people expect.

> +	return 1;
> +}
>  
> +static int nodemgr_bus_match(struct device * dev, struct device_driver * drv)
> +{
> +	if (dev->platform_data == &nodemgr_ud_platform_data)
> +		nodemgr_bus_match_ud(dev, drv);

		return nodemgr_bus_match_ud(dev, drv);

> +	if (dev->platform_data == &nodemgr_ne_platform_data)
> +		nodemgr_bus_match_ne(dev, drv);

		return nodemgr_bus_match_ne(dev, drv);

> +	return 0;
> +}
	
...
> --- a/drivers/ieee1394/nodemgr.h
> +++ b/drivers/ieee1394/nodemgr.h
> @@ -115,6 +115,29 @@ struct node_entry {
>  	struct csr1212_csr *csr;
>  };
>  
> +struct hpsb_node_driver {
> +	/* The name of the driver, e.g. mem1394 
> +	 * ?? I don't see where this is used for the protocol driver...
> +	 * and I certainly don't use it here at the moment. */
> +	const char *name;

Unless I am missing something, hpsb_protocol_driver.name is not used 
anywhere. Maybe it is just heritage from Linux 2.4. But removing it 
would constitute an API change which breaks out-of-tree drivers while 
providing little benefit.

But a hpsb_node_driver.name should not be added unless there is real use 
for it.

> +	/*
> +	 * The update function is called when the node has just
> +	 * survived a bus reset, i.e. it is still present on the bus.

Well, you don't call it yet. :-)

> +	 * However, it may be necessary to reestablish the connection
> +	 * or login into the node again, depending on the protocol. If the
> +	 * probe fails (returns non-zero), we unbind the driver from this
> +	 * device.
> +	 */
> +	int (*update)(struct unit_directory *ud);

	int (*update)(struct node_entry *ne);

Anyway, don't add this one either until you start using it in nodemgr.

> +	/* Our LDM structure */
> +	struct device_driver driver;
> +};
...

As mentioned, some further additions to nodemgr_suspend_ne(), 
nodemgr_resume_ne(), nodemgr_update_pdrv(), and probably struct 
nodemgr_ne_class and more seem necessary.

BTW, is it possible with this approach to bind multiple node_drivers to 
the same node_entry?
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



