Message-Id: <200402062136.i16LaXeG032368@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Sbp2: Speed of linux 2.4 much greater than linux 2.6 ??
In-Reply-To: <D83BE729537920468BF4AC22E74A9C0E0E6DA5@postman.hspg.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  6 14:00:10 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernd.Oelker@hspg.de
Cc: linux1394-devel@lists.sourceforge.net

On  6 Feb, Bernd Oelker [HSP] wrote:
> Linux 2.4.X( X> 20): sbp2 IDE - Hardisc abount 26 MB/sec and CPU load
> small (5-10 %)
> Linux 2.6: sbp2 same config: speed ist about 10 to 13 MByte/sec and CPU
> load is 100 % 

There is something wrong with that 2.6 kernel. Performance and
CPU load should be in the same range. Though it is entirely
possible that kernel 2.6 and its 1394 code don't work well, or
don't work at all, in some subreleases and/or some system
configurations.

> Any Ideas ?? (in modules.conf I set dma, speed etc, but nothing helps
> ??)

Check if perhaps 'verbose logging' is switched on in the kernel
configuration, or if the syslog indicates any problems.

> Has anybody reached sbp2 devices with Kernel 2.6 above let say 20 MBytes
> /sec ??

Yes. Here is a throughput test of 2.4.22 against 2.6.0:
http://marc.theaimsgroup.com/?l=linux1394-user&m=107374425232357&w=2
"there is actually a considerable improvement in blockwise write
performance of kernel 2.6 relative to kernel 2.4. However blockwise
read performance remains the same, and characterwise and rewrite
operations have become slightly slower for the time being."

...and a filesystem test:
http://marc.theaimsgroup.com/?l=linux1394-user&m=107377017922113&w=2
"There is a dramatic improvement in read performance
of the Firewire CD-ROM with kernel 2.6 relative to kernel 2.4.
It is like kernel 2.6 magically lets the CD spin a double times
faster. However harddisk performance is only unnoticeable
improved by 12% less CPU utilization."
-- 
Stefan Richter
-=====-=-=-- --=- --==-
http://arcgraph.de/sr/




