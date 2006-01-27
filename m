Message-ID: <43DA927B.9020802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de> <1138394427.20521.0.camel@localhost>
In-Reply-To: <1138394427.20521.0.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 13:40:00 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Fri, 2006-01-27 at 21:30 +0100, Stefan Richter wrote:
>> I suppose you won't drive mem1394 by nodemgr since mem1394 will care
>> for nodes, not units. (While nodemgr cares for units.)
...
> Is there any example driver that cares for nodes? Is there uevent/sysfs
> stuff for that already?

An example would be nodemgr itself. It starts one thread per 1394 bus 
which is woken up after each bus reset. It fetches the ROM of each node 
and then starts to act on units it found within nodes. Nodemgr also 
maintains sysfs interfaces for nodes (with ROM) and units.

Just browse the code starting at init_ieee1394_nodemgr, if you didn't do 
so already. I don't know if any of the high level drivers is structured 
in a way that matches what you want to do; I am only familiar with sbp2 
which is certainly very different from what you need. Perhaps you would 
like to implement a different infrastucture than that of nodemgr's 
one-thread-per-host, but still, the "struct hpsb_highlevel 
nodemgr_highlevel" seems to be a template with which you could get started.
-- 
Stefan Richter
-=====-=-==- ---= ==-==
http://arcgraph.de/sr/



