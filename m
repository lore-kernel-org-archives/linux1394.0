Message-ID: <492CA70F.7090405@s5r6.in-berlin.de>
Date: Wed, 26 Nov 2008 02:31:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 util to tell you connection speed (400 v. 800)?
References: <4929FB1A.1010604@tlinx.org> <492A5957.9090107@s5r6.in-berlin.de>
	<492C8DF1.3090300@tlinx.org>
In-Reply-To: <492C8DF1.3090300@tlinx.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linda Walsh <lkml@tlinx.org>
Cc: linux1394-devel@lists.sourceforge.net

Linda Walsh wrote:
> Stefan Richter wrote:
>> Linda Walsh wrote:
>>  
>>> Is there an easy way to tell if a device has connected at 400Mb vs.
>>> 800Mb?
>>>     
>>
>> Yes, from the connectors and cables used and the product descriptions.
> ---
>    So if the manufacturer has accidentally or purposefully used a cheaper
> part somewhere in the external device or the board, it would function at
> 800
> just because the box said so?  Ever heard the phrase, "trust but verify"?
> :-)

Simple:  All commodity SOHO 1394b hardware which ever came to market is
S800 capable.  There are only few expensive professional 1394b kits
which may be limited to less than S800; these are long-haul copper
connection kits or POF kits, and their data sheets will clearly indicate
what speeds they support.

>> With one exception:  I have seen a FireWire 800 card with two 9-pin
>> connectors and one 6-pin connector which wrongly uses the 6-pin
>> connector at S800 if this is connected with a 6-pin to 9-pin cable to a
>> FireWire 800 device.
>>   
> ---
>   ???  You are saying the FW800 card "speaks" at 800Mb/s over a 6-pin
> cable?

Over a 6-pin-to-9-pin cable.

> Or that it just tries to?

It runs at S800.

> I.e. messages emitted by the old
> or new drivers say '800', but you know it had to be 400 because of the
> cable being used?

The 1394b short-haul copper PHY specification says that a 1394b PHY port
which is soldered to a 6-pin connector (instead of a 9-pin connector)
must be hard-wired to use only legacy signaling.

The designer or manufacturer of my card forgot to do that, and hence
this 6-pin port happily configures itself for 1394b Beta signaling if a
1394b Beta capable port is detected at the other end of the cable.

This may go wrong because 6-pin-to-9-pin cables have a shielding which
is adequate for S400 but may be insufficient for S800.

>> What hardware do you use, which kernel, which driver stack (ieee1394 or
>> firewire), which method of performance measurements?
>>   
> Am using a Venus 3.5 HD enclosure and some brand-X card that lspci reads
> as a TI TSB82A2 IEEE-13943b Link Layer.  The Venus enclosure is
> about 18-24 months old, and has 3 connectors USB2, FW400 & FW800.  It
> supports 2 disks that can be used in single or RAID-0 format (and I
> think RAID-1&JBOD).  I seem to remember the Seagate 400GB drives I
> currently have inside them, would get around 60-70MB/s read using
> hdparm -t --direct, or using dd with direct I/O.

You surely get much less than that as S400, not to mention USB.
(Actually, if you use the old ieee1394 drivers, then FireWire 400 may be
slower than USB 2.0.)

You definitely have S800.  But what we don't know and cannot easily know
is whether 1394b BOSS arbitration or the less efficient 1394a gap based
arbitration is used.  Most certainly the former.  If you use the old
drivers, you can test whether you see a performance difference after
# modprobe raw1394
# echo p 0x00600000 | firecontrol
If there is no difference, than BOSS arbitration is active.

> I'm was sorta hoping to get in the 90's(MB/s) with a RAID-0 and FW-800.

About 70 MB/s is what I typically observe.  Also, I never noticed a
clear performance difference of hardware "R"AID-0 vs. singe drives or
JBOD, but that's an issue with the SBP-2 chip in the disk enclosure, not
with the drivers.

There may be tricks to get a little bit more throughput out of S800 HDDs
but nobody had the time to implement and test them yet.  (I'm thinking
of dynamically appended ORB lists and of SBP-3 faststart.)  If you have
the old drivers, you could try
# modprobe -r sbp2
# modprobe sbp2 serialize_io=N
which switches on ORB lists.  But this may end badly because sbp2 is
buggy in this mode.

Furthermore, use kernel 2.6.25 or newer for SBP-2.
-- 
Stefan Richter
-=====-==--- =-== ==-=-
http://arcgraph.de/sr/



