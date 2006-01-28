Message-ID: <43DB7080.6070508@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>	 <1138399669.20521.19.camel@localhost>  <43DB5986.1090008@s5r6.in-berlin.de> <1138449521.20521.38.camel@localhost>
In-Reply-To: <1138449521.20521.38.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 05:27:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Sat, 2006-01-28 at 12:46 +0100, Stefan Richter wrote:
...
>>    Root leaf entries and unit leaf entries are disparate sets of ROM
>>    entries.
> 
> ok. I don't really have a clue about firewire.

Well, config ROMs are more about the CSR architecture than FireWire 
architecture, and I don't know much about it either. :-)

...
>>Also note that there will probably be no other driver which needs an 
>>extension like you are proposing. Therefore take extra care to keep your 
>>nodemgr as lean and clean as possible. For example, IMO you should not

["nodemgr extension", not "nodemgr" was what I wanted to write.]

>>implement the IEEE1394_MATCH_VENDOR_ID feature if there is no driver 
>>which requires it.
> 
> Well, ok. However, the approach you proposed requires keeping another
> thread around for node scanning, and, more importantly, makes it really

The default workqueue thread could be used.

> difficult to bind the drivers to the correct parts on the ieee1394 bus.

OK. Although I don't think it would be too costly to do, it would indeed 
duplicate existing nodemgr functionality.

>>In general, I would prefer if mem1394 would manage without any nodemgr 
>>extension.
> 
> Hm. Since nodemgr manages the ieee1394 bus, I don't think this is
> possible.

Well, as mentioned, nodemgr has two purposes so far:
  - Fulfill bus management functions.
  - Dispatch unit-dependent protocol drivers via Linux driver core.

Applications which are not unit dependent don't really need nodemgr. 
Look at how little dv1394, raw1394, video1394 interact with nodemgr.

> That said, I'll abandon my patches in favour of some new node_driver
> instead of abusing the protocol driver.

Sounds promising. Thanks for considering this.
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



