Message-Id: <200403172105.i2HL5a8G019916@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394b...bandwidth...
In-Reply-To: <40581865.7010702@cs.hongik.ac.kr>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 13:06:06 2004
Content-Type: TEXT/plain; charset=iso-2022-jp
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: yjcho@cs.hongik.ac.kr
Cc: linux1394-devel@lists.sourceforge.net

On 17 Mar, 조율제 wrote:
> 5. Hard : Samsung 80GB 7200rpm
> 1. 1394b seq read
> 128MB : 2,343,005 microsecond

55 MB/s sounds plausible to me for such a harddisk over S800.
I am not sure if this is already 'beta mode' arbitration but I
would guess so.

If you know the specs, you could decrease the gap count by
sending phy config packets, e.g. with Manfred Weihs'
1394commander. If decreased gap counts do not change the
performace, then you know that the devices are talking beta.

> 2. 1394a seq read
> 128MB : 5,454,711 microsecond

23 MB/s is exactly what I already get with a 5400 RPM disk over
S400. The factor with the biggest performance impact here is the
1394-1995 bus arbitration. The arbitration gaps can be tuned with
the gap count. My disk delivers 35 MB/s with a very low gap
count.

I don't know how much the PCI bus and other factors weigh in. But
if you tested on a relatively idle system, the main factors are
bus arbitration (on S400) and speed of the harddisk drive, IMO.
-- 
Stefan Richter
-=====-=-=-- --== =---=
http://arcgraph.de/sr/




