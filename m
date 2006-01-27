Message-ID: <43DA9951.1000307@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>
In-Reply-To: <1138397089.20521.11.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 14:09:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Fri, 2006-01-27 at 22:17 +0100, Johannes Berg wrote:
>>How about adding a new flag IEEE1394_MATCH_NODE_ENTRY_NOT_UD so that I
>>can get node entries instead of unit directory entries?
...
> Maybe I should explain a bit: the point is that nodemgr handles all
> the sysfs/device tree stuff, and obviously I'll need to plug in to that
> anyway,

Do you need to do so? I am somehow not convinced. What is it what you 
need ieee1394's interface to the driver core for?
-- 
Stefan Richter
-=====-=-==- ---= ==-==
http://arcgraph.de/sr/



