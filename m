Message-ID: <43DA82E1.1040502@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
In-Reply-To: <1138390474.5983.63.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 12:33:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Fri, 2006-01-27 at 20:29 +0100, Stefan Richter wrote:
>> take care to "debounce" node additions and removals
> 
> Eh, how would I do that? Delay allocating a bit after my .probe routine
> is called, just in case .remove is called soon after?

I'd say, simply implement a delay after mem1394 detected a change of the 
number of nodes on the bus(es). I suppose you won't drive mem1394 by 
nodemgr since mem1394 will care for nodes, not units. (While nodemgr 
cares for units.)
-- 
Stefan Richter
-=====-=-==- ---= ==-==
http://arcgraph.de/sr/



