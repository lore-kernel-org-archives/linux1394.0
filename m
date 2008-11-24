Message-ID: <492A5957.9090107@s5r6.in-berlin.de>
Date: Mon, 24 Nov 2008 08:35:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 util to tell you connection speed (400 v. 800)?
References: <4929FB1A.1010604@tlinx.org>
In-Reply-To: <4929FB1A.1010604@tlinx.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linda Walsh <lkml@tlinx.org>
Cc: linux1394-devel@lists.sourceforge.net

Linda Walsh wrote:
> Is there an easy way to tell if a device has connected at 400Mb vs. 800Mb?

Yes, from the connectors and cables used and the product descriptions.

With one exception:  I have seen a FireWire 800 card with two 9-pin
connectors and one 6-pin connector which wrongly uses the 6-pin
connector at S800 if this is connected with a 6-pin to 9-pin cable to a
FireWire 800 device.

> While my benchmarks for FW400 usually outperform USB2(480), I haven't
> gotten any benchmarks to clearly show 800Mb as a benefit -- am wondering
> if maybe the hardware, I'm using, while claiming to support fw800, really
> only supports the 400Mb speed...

What hardware do you use, which kernel, which driver stack (ieee1394 or
firewire), which method of performance measurements?

If you use the old ieee1394 and it is an SBP-2 device (storage device),
have a look at the initialization messages from sbp2 in the output of
"dmesg" from the moment on when the disk was plugged in.  E.g.:
ieee1394: sbp2: Node 0-00:1023: Max speed [S800] - Max payload [4096]

If you use the new drivers, you get the speed logged for every type of
device except hubs or repeaters:
Nov 24 08:22:44 stein firewire_core: created device fw1: GUID
00101003ae0001e0, S800

These speeds reflect the actual connection speed due to the PHY speeds
across all cable hubs between PC and device and due to link speed of PC
and device.
-- 
Stefan Richter
-=====-==--- =-== ==---
http://arcgraph.de/sr/



