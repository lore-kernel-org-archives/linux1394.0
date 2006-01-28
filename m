Message-ID: <43DB790C.9040305@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>	 <1138399669.20521.19.camel@localhost> <43DAA94C.5090604@s5r6.in-berlin.de>	 <1138404765.20521.30.camel@localhost> <43DB6A3B.7070402@s5r6.in-berlin.de> <1138453953.20521.50.camel@localhost>
In-Reply-To: <1138453953.20521.50.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 06:04:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> When does a bus reset happen?

  - when a node is plugged in/ out, powered on/ off
  - when a Bus Manager, Isochronous Resource Manager, or IRM contender
    issues a bus reset to ensure optimum functionality of the bus
  - when application layer software on any node issues a bus reset,
    for example to notify all other nodes of a changed ROM

Moreover, electrically unstable buses may be plagued by false bus resets.

> (i.e. would this bite users frequently?)

If I was to implement mem1394, I would not bother with bus reset 
handling for first iterations of the driver. Users of this driver will 
be able to avoid bus resets while accessing it.

Two hooks are provided for bus reset handling: 
hpsb_highlevel.host_reset() is called immediately when a bus reset 
occurs, and hpsb_protocol_driver.update() is called when nodemgr is done 
with node scanning after a bus reset. hpsb_highlevel.host_rest() is 
called from IRQ context, hpsb_protocol_driver.update() from nodemgr's 
process context.

...
>> check linux/Documentation/CodingStyle chapter 11.
> 
> Right, I'll probably not even need this. Not sure what you wanted to
> point out about coding style with this macro though?

Could be named in upper case, or could be an inline function. But it is 
not an important point at all. :-)
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



