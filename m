Message-ID: <43DBAECB.7060408@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>	 <1138399669.20521.19.camel@localhost> <43DB5986.1090008@s5r6.in-berlin.de>	 <1138449521.20521.38.camel@localhost> <43DB7080.6070508@s5r6.in-berlin.de>	 <1138455335.20521.53.camel@localhost>  <43DB9D7B.4020004@s5r6.in-berlin.de> <1138466749.20521.66.camel@localhost>
In-Reply-To: <1138466749.20521.66.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 09:53:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Sat, 2006-01-28 at 17:36 +0100, Stefan Richter wrote:
>> No, wait, an LDM representation is necessary 
>> in order to get hotplug events, or isn't it? This would effectively mean 
>> we are back at nodemgr. (No hotplug events -> no automatic creation of 
>> proper device files, right?)
> 
> Right. That's the problem.

Perhaps we should introduce a pseudo unit_directory. "Node drivers" like 
mem1394 could then hook into this pseudo unit_directory. "Node drivers" 
would suddenly become just like "protocol drivers". Nodemgr's existing 
unit directory handling would be reused to great extent.

nodemgr_bus_match() could recognize a pseudo unit_directory by a new 
flag for unit_directory.flags. A driver which likes to bind to the 
pseudo unit_directory could be recognized by a new flag for 
ieee1394_device_id.match_flags, or by ieee1394_device_id.match_flags == 
0, or perhaps by ieee1394_device_id.id_table == NULL...
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



