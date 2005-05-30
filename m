Message-ID: <429B5BD8.2020108@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and testing Al Viro's patch
References: <46a038f9050528042830d7d535@mail.gmail.com>	 <46a038f90505290629249a53d2@mail.gmail.com>	 <4299E931.8030406@s5r6.in-berlin.de> <46a038f9050530021340c3f13e@mail.gmail.com>
In-Reply-To: <46a038f9050530021340c3f13e@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 30 11:33:58 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Martin Langhoff <martin.langhoff@gmail.com>

Martin Langhoff wrote:
>  - it works with the stock Ubuntu 2.6.11-1-powerpc kernel, as well as
> a hand-compiled 2.6.11.9
>  - it does NOT work with 2.6.11 + latest ieee + Al Viro's patches. It
> doesn't error out, but the device isn't detected by hotplug
>  - it works without need for serialize_io or force_login_hack

I.e. the latest drivers ignore the disk silently = don't recognize it as 
SBP-2 device, thus don't bind it to sbp2? --- Or does sbp2 attempt to login?

The normal log contains a message either if sbp2 logged in or if  a 
login failed. Furthermore, a "/sys/bus/ieee1394/devices/*-0/" directory 
exists if ieee1394's nodemgr detected an SBP-2 unit directory, and a 
symlink "driver -> ../../../../../../bus/ieee1394/drivers/sbp2/" appears 
in the "*-0/" directory.

> I can post a verbose log of the session with 2.6.11.9 if you're
> interested. I won't post the faulty ones... most were done with the
> patched (botched) sbp2.

More interesting to know is at which point the recent drivers regressed. 
If sbp2 succeded to login, the scsi patch becomes suspect. (I have not 
tried the patch. I don't even know whether it is actually applicable to 
Linux 2.6.11.)

> Performance, however, is really weird. The drive is a laptop HD 4500
> rpm, rather sluggish. But transfer is slower with FW than with USB2!
> 
> rsync stats of an 890MB directory across two hfsplus partitions within
> the drive over firewire (and "time" timings):
> 
> Number of files: 536
> Number of files transferred: 476
> Total file size: 890767851 bytes
> Total transferred file size: 890767851 bytes
> Literal data: 890767851 bytes
> Matched data: 0 bytes
> File list size: 10373
> Total bytes sent: 890907640
> Total bytes received: 9540
> 
> sent 890907640 bytes  received 9540 bytes  5959312.24 bytes/sec
> total size is 890767851  speedup is 1.00
> 
> real    2m28.503s
> user    0m18.066s
> sys     0m7.649s

5.7 MB/s for an on-disk copy; that is not necessarily that bad.

> And the same copy operation over USB:
[...]
> real    1m51.668s
> user    0m16.941s
> sys     0m8.969s

7.6 MB/s...

Here is what I get with an IEEE1394a bus, measured by "hdparm -tT" 
(block device read performance, i.e. no filesystem overhead):

  - 16.7 MB/s with an old 10 GB 2.5" disk, 4200 rpm
  - 23 MB/s with a 80 GB 2.5" disk, 4200 rpm
  - 25 MB/s with the 80 GB disk and gap count optimization

(Gap count optimization increases FireWire bus bandwidth. Darwin and 
Windows implement this; it can be manually reproduced under Linux using 
1394commander.)
-- 
Stefan Richter
-=====-=-=-= -=-= ====-
http://arcgraph.de/sr/



