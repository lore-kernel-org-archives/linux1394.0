Message-ID: <43DA6F3D.9040604@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost> <43D94139.7010302@s5r6.in-berlin.de> <200601270944.33161.dan@dennedy.org>
In-Reply-To: <200601270944.33161.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 11:09:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Thursday 26 January 2006 1:38 pm, Stefan Richter wrote:
...
>>existing 1394
>>drivers which use character devices could be converted to create only
>>as many devices as necessary instead of a fixed number of devices.
> 
> The distros are still not fully caught up on usage of udev to dynamically 
> create device files for ieee1394 and the information about how to create them 
> manually has been around for a while on more sites than linux1394.org. I just 
> think it would be hostile to users to change the minor numbers already in 
> usage today.

Yes, that's right. The "support costs" of moving existing drivers to dynamically 
assigned minors would by far outweigh the benefit of variable numbers, at least 
for a foreseeable time.
-- 
Stefan Richter
-=====-=-==- ---= ==-==
http://arcgraph.de/sr/



