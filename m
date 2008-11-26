Message-ID: <492DBC6B.7020908@s5r6.in-berlin.de>
Date: Wed, 26 Nov 2008 22:15:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 util to tell you connection speed (400 v. 800)?
References: <4929FB1A.1010604@tlinx.org> <492A5957.9090107@s5r6.in-berlin.de>
	<492C8DF1.3090300@tlinx.org> <492CA70F.7090405@s5r6.in-berlin.de>
	<492CA83C.4070603@s5r6.in-berlin.de>
In-Reply-To: <492CA83C.4070603@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linda Walsh <lkml@tlinx.org>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I'll try to remember to measure some of my disks later today.

Intel 945GM based PC with TSB82AA2 controller on a PCIe card (with
XIO2000 bridge), first number is from hdparm -tT, second from hdparm -tT
--direct.  Averages from three measurements, using the new firewire drivers.

OXUF 922 + Seagate IDE 400 GB at 7200 RPM:  63 MB/s, 68 MB/s

OXFW 912 + 2 Hitachi IDE 500 GB at 7200 RPM in hardware RAID-0 (or maybe
only spanning, who knows):  76 MB/s, 83 MB/s

OXUF 924DSB + 2 Seagate SATA 750 GB at 7200 RPM in hardware RAID-0:
77 MB/s, 84 MB/s


Uh, wait a second.  I repeated the tests with the latter dual SATA
enclosure with the old drivers:

sbp2 serialize_io=Y (safe default):  77 MB/s, 84 MB/s

sbp2 serialize_io=N (mode with ORB lists, but slightly buggy
implemented):  85 MB/s, 86 MB/s
-- 
Stefan Richter
-=====-==--- =-== ==-=-
http://arcgraph.de/sr/



