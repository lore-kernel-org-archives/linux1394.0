Message-ID: <452CD289.50002@s5r6.in-berlin.de>
Date: Wed, 11 Oct 2006 13:16:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
	<200609270026.30176.dan@dennedy.org>
	<451AAF5A.50303@s5r6.in-berlin.de>
	<452CCF5C.2000306@s5r6.in-berlin.de>
In-Reply-To: <452CCF5C.2000306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

>> Dan Dennedy wrote:
>>>  As long as raw1394 returns EAGAIN 
>>> during reset pending nodemgr completion, libavc1394, librom1394, 
>>> libice61883, and libdc1394 will act appropriately.
...
>  - A per-host bitmap were raw1394 sets a flag for each PHY ID it knows
>    it may allow unprivileged access to,

Or two bitmaps:
	bm1 + bm2 for nodes that were registered with raw1394,
	bm1 only for current nodes,
	bm2 for all registered nodes until they get deregistered.

>  - a bus reset handler which clears this bitmap,

clears bm1 but lets bm2 alone

>  - a probe callback and update callback which set the according flag
>    in the bitmap,

     (probe and update set flags in bm1 and bm2)

   - a remove callback which clears flags in bm1 and bm2

>  - a check for the proper flag in the bitmap in the async request
>    functions. (Would eliminate the lookup of driver entries and of
>    nodemgr's node entries.)

	if (bm1 & (1 << phyid))
		access(...);
	else if (bm2 & (1 << phyid))
		return -EAGAIN;
	else
		return -EACCESS;

With better names:
s/bm1/nodes_current/
s/bm2/nodes_registered/
These 63bit or 64bit bitmaps would go into raw1394's host_info.
-- 
Stefan Richter
-=====-=-==- =-=- -=-==
http://arcgraph.de/sr/



