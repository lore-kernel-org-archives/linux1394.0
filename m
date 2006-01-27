Message-ID: <43DA7498.8000703@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
In-Reply-To: <1138361413.5983.22.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 11:32:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Thu, 2006-01-26 at 22:38 +0100, Stefan Richter wrote:
>>Will mem1394 require a variable number of character devices?
> 
> Yes. I'll want to have it create a device for each plugged in node on
> the bus. Or does that sound wrong?

Sounds like a natural thing to do from what I gathered from the discussion of 
FreeBSD's fwmem device. Of course you should take care to "debounce" node 
additions and removals, i.e. not to end up with rapid successions of device file 
allocation and deallocation.
-- 
Stefan Richter
-=====-=-==- ---= ==-==
http://arcgraph.de/sr/



