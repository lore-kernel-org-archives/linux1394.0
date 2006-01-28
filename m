Message-ID: <43DB5986.1090008@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost>  <1138397089.20521.11.camel@localhost> <1138399669.20521.19.camel@localhost>
In-Reply-To: <1138399669.20521.19.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 03:49:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
...
> +static int nodemgr_bus_match_ne(struct device * dev, struct device_driver * drv)
> +{
> +	struct hpsb_protocol_driver *driver;
> +	struct node_entry *ne;
> +	struct ieee1394_device_id *id;
> +
> +	ne = container_of(dev, struct node_entry, device);
> +	driver = container_of(drv, struct hpsb_protocol_driver, driver);
> +
> +	/* open question: do we want/need ignore_driver here? */
> +	if (ne->in_limbo /* && ne->ignore_driver */)
> +		return 0;
> +
> +	for (id = driver->id_table; id->match_flags != 0; id++) {
> +		if (!(id->match_flags & IEEE1394_MATCH_NODE_ENTRY))
> +			continue;
> +
> +		if ((id->match_flags & IEEE1394_MATCH_VENDOR_ID) &&
> +		    id->vendor_id != ne->vendor_id)
> +			continue;
> +		return 1;
> +	}
> +
> +	return 0;
> +}

This looks rather like a misuse of hpsb_protocol_driver to me:

  - hpsb_protocol_driver.id_table is meant to match leaves which are
    found in configuration ROMs' unit directories. Root leaf entries and
    unit leaf entries are disparate sets of ROM entries.

  - hpsb_protocol_driver.update() only works for unit directories, not
    for nodes.

  - A "protocol driver" talks to units which implement a protocol...
    A driver which binds to nodes instead of units is something different
    from what I would call a "protocol driver"

Furthermore, your nodemgr extension seems incomplete. Don't you need to 
extend nodemgr_suspend_ne() and nodemgr_resume_ne() too?

If a hypothetical node_entry-bound driver matched one or more root leaf 
entries (currently only Module_Vendor_Id), what if one of those entries 
is changed later by the remote node? More generally spoken, your nodemgr 
extension does not provide update methods to node_entry-bound drivers. 
(OTOH, the only foreseeable driver of this class, mem1394, neither 
matches any root leaf entries nor cares for update calls.)

Also note that there will probably be no other driver which needs an 
extension like you are proposing. Therefore take extra care to keep your 
nodemgr as lean and clean as possible. For example, IMO you should not 
implement the IEEE1394_MATCH_VENDOR_ID feature if there is no driver 
which requires it.

In general, I would prefer if mem1394 would manage without any nodemgr 
extension. But I am absolutely not the one to make the decision.
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



