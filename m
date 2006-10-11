Message-ID: <452CCF5C.2000306@s5r6.in-berlin.de>
Date: Wed, 11 Oct 2006 13:02:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
	<200609270026.30176.dan@dennedy.org>
	<451AAF5A.50303@s5r6.in-berlin.de>
In-Reply-To: <451AAF5A.50303@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote on 2006-09-27:
> Dan Dennedy wrote:
>> On Tuesday 26 September 2006 01:36, Stefan Richter wrote:
>>> What if we deny async read/write/lock access by default but enable it
>>> (for address ranges or totally) if a device was bound to the raw1394
>>> driver?
...
>> The only problem I forsee is the timing between nodemgr and protocol libs on 
>> bus reset. The libs are not doing anything on reset, but the apps using the 
>> libs could be using the libs immediately. As long as raw1394 returns EAGAIN 
>> during reset pending nodemgr completion, libavc1394, librom1394, libice61883, 
>> and libdc1394 will act appropriately. I know raw1394 does not check 
>> in_bus_reset, but lower levels do. So, I am not yet sure if EAGAIN will be 
>> issued in that situation.
> 
> We actually have to check for hpsb_node_entry_valid().
...

If we really wanted to go this route, we could for example add the
following things to raw1394:
 - A per-host bitmap were raw1394 sets a flag for each PHY ID it knows
   it may allow unprivileged access to,
 - a bus reset handler which clears this bitmap,
 - a probe callback and update callback which set the according flag
   in the bitmap,
 - a check for the proper flag in the bitmap in the async request
   functions. (Would eliminate the lookup of driver entries and of
   nodemgr's node entries.)
-- 
Stefan Richter
-=====-=-==- =-=- -=-==
http://arcgraph.de/sr/



