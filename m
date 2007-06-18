Message-ID: <4676D821.4030509@s5r6.in-berlin.de>
Date: Mon, 18 Jun 2007 21:08:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH v3] firewire: optimize gap count with 1394b leaf nodes
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de>	
	<20070611184822.GA25812@redhat.com>	
	<466DAB7E.6030504@s5r6.in-berlin.de>	
	<tkrat.d5a6632ddd0e44ee@s5r6.in-berlin.de>	
	<59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>	
	<tkrat.4005606b2fa823cd@s5r6.in-berlin.de>	
	<tkrat.d9ab0e329f1ceb0a@s5r6.in-berlin.de>
	<59ad55d30706181104v1ce7cfcbg86aafb2fb64ab041@mail.gmail.com>
In-Reply-To: <59ad55d30706181104v1ce7cfcbg86aafb2fb64ab041@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 6/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> > Table-based gap count optimization cannot be used if 1394b repeater PHYs
>> > are present.  But it does work with 1394b leaf nodes.
>>
>> BTW, here are results from a stupid hdparm -tT test.  Devices used:
>> (A) 1394b PCIe card, (B) 1394b OXFW912 dual-disk stripeset, (C) 1394a
>> StorageLynx 2.5" disk.
>>
>> (B) -- (A) -- (C) gives 47 MB/s for B and 21 MB/s for C, when only one
>> of B or C is used at a time.  This configuration works with legacy
>> arbitration and default gap count.

("default" = 63 of course)

> Are the 21MB/s here with or without your patch?  I'm guessing with,
> and in that case, what's the throughput without?
> 
>> (B) -- (A) gives 70 MB/s.  It's BOSS arbitration of course.
>>
>> (A) -- (C) gives 26 MB/s.  It's legacy arbitration with gap count = 5.

Yes, that's all with the patch.  Without the patch, B--A--C as well as
B--A are exactly the same, only A--C is 21 MB/s then.  The patch doesn't
change B--A--C because A is a beta repeater there.  A is only a leaf in
A--C, therefore it's being optimized by the patch.

Needless to say, 3.5" disks show a bigger difference of before vs. after
the patch in the A--C case than 2.5" disks do.  StorageLynx with 3.5"
7200rpm disk:  35 MB/s with patch, 25 MB/s without.

PS:  When I experimented with gap count optimization via 1394commander a
year ago (with a different card and partially with different disks; same
1394b PHY on all devices but perhaps different errata revisions of that
PHY), I observed optimum gap counts of about 12 or even something like
32 for legacy arbitration over 1394b repeaters with one or only few
cable hops.
-- 
Stefan Richter
-=====-=-=== -==- =--=-
http://arcgraph.de/sr/



