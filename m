Message-Id: <200502082229.j18MTjZ5024317@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: Why are firewire writes significantly slower?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 14:32:08 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ken Offer wrote:
> Why doesn't Linux perform near the same speed on firewire writes as 
> MacOS X 10.3?

There may be a variety of reasons.

> Machine:       PowerPC G4 Xserve
> Drive:         FireATA FWB2AA35D

Is this an S400 or an S800 device? If it is the latter, are the S800
ports of the Xserve or of the disk not capable of 1394b Beta mode, or
was such a device (e.g. another 1394a device) connected to the bus
during the test?

In other words, does 'echo p 0x00450000 | 1394commander' enhance test
results if issued immediately before the test? (You can quickly check
whether this has an effect at all, without running your benchmark again:
Just run 'hdparm -tT /dev/sdx' before and after these commands.)

> Data Rate      OS
> ==============================
> 48.38 MB/s     MacOS X 10.3
> 29.60 MB/s     Yellow Dog 3.01 with the kernel 2.4.25-ben1 (SMP).
> 
> Same machine and drive for both tests.  Granted the file system is 
> different (HFS+ vs. XFS), but I would expect the XFS file system to be 
> faster than HFS+.

I suppose you conceived a benchmark that actually measured the same
things under both systems. (I.e. you performed it with empty partitions
at the same cylinders of the harddisk, went through the same working
sets, and eliminated stochastic influences.)

I do not know what the performance status of the various Linux
filesystems are on the PPC platform. XFS has to maintain a journal,
HFS+ has to do so only if you activated the optional journaling for the
partition.

> Are the linux drivers simply less efficient?

Definitively. But the hard question is at which level the most
significant performance loss was caused for your particular setup.

> P.S. - before someone says "install a 2.6" kernel, I've tried.

Kernel 2.6 features a few improvements of the block IO layer. However
these improvements are less effective for SBP-2 harddisks; IME they are
practically irrelevant to S400 SBP-2 harddisks.
-- 
Stefan Richter
-=====-=-=-= --=- -=---
http://arcgraph.de/sr/




