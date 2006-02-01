Message-ID: <43E10EEB.1080400@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Raid5 over sbp2 : sbp2 command abort
References: <fd8d0180601300550k7316bb14t@mail.gmail.com>	 <43DE7053.1030706@s5r6.in-berlin.de>	 <17374.36482.175051.360224@cse.unsw.edu.au>	 <43DFABBA.50303@s5r6.in-berlin.de> <fd8d0180601312349i24a60ab1g@mail.gmail.com>
In-Reply-To: <fd8d0180601312349i24a60ab1g@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  1 11:45:07 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Barre <francois.barre@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Francois Barre wrote:
...
> I had 3 sbp2
> devices connected, worked great. But when I plugged the 4th, dmesg
> cried about a login/logout problem on sbp2, but the device appeared

This was just because our code scans nodes and reconnects to them 
sequentially. This may take longer than the SBP-2 reconnect window. Sbp2 
then falls back to re-login instead of reconnect. No problem as long as 
the login is granted by the disk again. Parallelized node scanning is 
planned to be implemented eventually.

> and binded as scsi device. Except that the overall throughput of my
> drives falls from 10MB/s to 200KB/s.
> I mean : reading/writing to the 3 first drives was ok, but the 4th was
> really slow...
> Any clue ?

I have no idea. I saw asymmetric results when trying to fully utilize 
two FireWire cards on the same 32bit PCI bus; but I understood you have 
only a single FireWire controller. (I think I never tried to access more 
than 3 FireWire disks in parallel yet, need to check this some day.)
-- 
Stefan Richter
-=====-=-==- --=- ----=
http://arcgraph.de/sr/



