Message-ID: <432BD175.3060108@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2.serialize_io (was Re: Firewire HD Enclosure using Genesys
 chip)
References: <432A8EDE.7010407@users.sourceforge.net> <200509161452.23620.Andreas.Klauer@metamorpher.de> <432B175F.6040003@s5r6.in-berlin.de> <200509162244.29000.Andreas.Klauer@metamorpher.de> <432B4EF8.9000905@s5r6.in-berlin.de>
In-Reply-To: <432B4EF8.9000905@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 17 01:20:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

I wrote:
> here are some numbers to compare serialize_io=0 versus 
> serialize_io=1. All tests on Linux 2.6.13.1 plus linux1394.org's drivers.
> 
> d1) Macpower IceCube, OXFW911, Samsung SV1204H 5400rpm, 13% full
> d2) Macpower IceCube 800+, OXUF922, Seagate ST340083 7200rpm, 40 % full
> d3) DViCO Momobay FX-3A, TI StorageLynx, Maxtor 4A300J0? 5400rpm, empty
> 
> d1 and d3 are S400 devices, d2 is S800. d1 and d2 are connected to a 
> 1394b card (32bit PCI), gap count is 0xc. d3 is connected to an 1394a 
> card, gap count is 0x5.

PS:
d4) same as d3, but now without gap count optimization

> hdparm -tT  (raw block read)
> ----------
> d1)  29 MB/s | 26 MB/s | 92%
> d2)  52 MB/s | 36 MB/s | 69%
> d3)  35 MB/s | 33 MB/s | 96%
   d4)  21 MB/s | 21 MB/s | ~100%

> copy a 700 MB file from IDE to SBP-2  (filesystem write, big file)
> ------------------------------------
> d1)  18 MB/s | 17 MB/s | 95%
> d2)  25 MB/s | 18 MB/s | 71%
> d3)  23 MB/s | 23 MB/s | 97%
   d4)  18 MB/s | 18 MB/s | ~100%

> untar Linux source from IDE to SBP-2  (filesystem write, small files)
> ------------------------------------
> d1)   9 MB/s |  8 MB/s | 87%
> d2)  14 MB/s | 10 MB/s | 76%
> d3)  15 MB/s | 14 MB/s | 95%
   d4)  13 MB/s | 13 MB/s | ~100%

> Conclusion: The question whether to use serialize_io=0 or =1 is not that 
> important for S400 disks.

The difference between serialize_io=0 or =1 drops even below the 
tolerance of these benchmarks if run without gap count optimization, 
i.e. without further tricks on top of the current drivers. Therefore the 
default value of serialize_io is irrelevant for 1394a devices as long as 
gap count optimization is not implemented. (I did not check CPU 
utilization though which I consider a marginal factor.)

> But it has considerable impact on S800 disks. 

This still holds true since pure 1394b buses are not affected by gap 
count optimization. According to my results above, performance of S800 
disks falls practically down into the range of S400 disks if 
serialize_io=1 is used.

(I guess though that there are still performance gains of S800 buses 
compared to S400 for scenarios where more than 2 nodes are attached to 
the bus and use it concurrently, despite serialize_io=1.)
-- 
Stefan Richter
-=====-=-=-= =--= =---=
http://arcgraph.de/sr/



