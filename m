Message-ID: <418CBD03.3030804@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire module issues w/ kernel 2.6...
References: <418C8171.90404@berkeley.edu>
In-Reply-To: <418C8171.90404@berkeley.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  6 04:06:49 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Kyle wrote:
> I am using kernel 2.6.8-1.521, fedora core 2 kernel...i have had 
> firewire issues ever since leaving the 2.4 kernel...the device would die 
> and i would get "rejecting dead scsi device" etc...

Yes, kernel 2.6 works for some people (like me) for the most part but 
other people see problems identical or similar to those you reported:
- transactions fail some time during transfers, e.g. sooner or later
   after access to an SBP-2 disk began,
- transactions fail already during very basic operations, e.g. CSR
   fetching by nodemgr (ieee1394 driver) or SBP-2 login (sbp2 driver).
   Requests/responses go out and in but seem to go out of order in the
   kernel somehow.
Exact circumstances and reasons of these failures are unknown. Sometimes 
the serialize_io=1 option for modprobe sbp2 helped to avoid IO errors 
but the bugs in kernel 2.6 seem to be immune against it recently.

I work with an unpatched 2.6.8.1 from kernel.org (except for slightly 
updated 1394 drivers, but that does not matter here) with a fairly basic 
configuration, e.g. no SMP (should also not matter), no power 
management, no LVM and so on. Note that this is not a recommendation for 
a particular kernel or drivers because there are further known bugs in 
the configuration I use. At this point I can only recommend kernel 2.4 
from the IEEE 1394 users' point of view (except eth1394).

 > the node would keep
> changing too...it would go from /dev/sda1 to sdb1, sdc1 sdd1 etc...

This is perhaps caused by sda offlined but not removed by the scsi 
driver, then the disk being re-attached and associated with sdb and so on.
-- 
Stefan Richter
-=====-=-=-- =-== --==-
http://arcgraph.de/sr/




