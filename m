Message-ID: <432B4EF8.9000905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: sbp2.serialize_io (was Re: Firewire HD Enclosure using Genesys chip)
References: <432A8EDE.7010407@users.sourceforge.net> <200509161452.23620.Andreas.Klauer@metamorpher.de> <432B175F.6040003@s5r6.in-berlin.de> <200509162244.29000.Andreas.Klauer@metamorpher.de>
In-Reply-To: <200509162244.29000.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 16:03:18 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

Andreas Klauer wrote:
> On Friday 16 September 2005 21:05, Stefan Richter wrote:
>>15 MB/s is too little if it is what hdparm reports. More than 20 MB/s
>>are usually measured on S400 attached harddisks, except old 2.5" disks.
>>15 MB/s are OK though if it went through a filesystem.
> 
> 
> Which raises the question, why is it so little? ;)
> Nah, I don't want to bother you, sorry about that.
> 
> `cp -vg' over filesystem actually reports higher values than hdparm when 
> reading from the disk (16MiB/s as opposed to 15MB/s), don't know which one 
> to believe.

Strange.

> Writing is much slower at only 10-12MiB/s (the disk is nearly 
> full though, so maybe that's an issue too, harder to get free blocks?)

High disk space utilization has noticeable impact on raw disk 
performance and filesystem performance as I saw myself again right now: 
Untaring a tarball of Linux sources (213 MB) on a 89% full disk took 28s 
on average, and only 16s on the same disk if only 40% full.

> I actually just found out I can get 20MB/s out of it, using some gap count 
> lines with 1394commander which were posted some time ago on this mailing 
> list. Yes, I'm just too lazy to bother with these things all the time...
> 
> Using this, cp (reading) says 21MiB/s, writing jumps between 13-19MiB/s, 
> averaging at about 15MiB/s.
> 
> Oh well, it's fast enough for doing backups on hard disk and DVD ;-)

OK, here are some numbers to compare serialize_io=0 versus 
serialize_io=1. All tests on Linux 2.6.13.1 plus linux1394.org's drivers.

d1) Macpower IceCube, OXFW911, Samsung SV1204H 5400rpm, 13% full
d2) Macpower IceCube 800+, OXUF922, Seagate ST340083 7200rpm, 40 % full
d3) DViCO Momobay FX-3A, TI StorageLynx, Maxtor 4A300J0? 5400rpm, empty

d1 and d3 are S400 devices, d2 is S800. d1 and d2 are connected to a 
1394b card (32bit PCI), gap count is 0xc. d3 is connected to an 1394a 
card, gap count is 0x5. I tested with optimized gap count because it 
emphasizes any effect that serialize_io might have and because it could 
become a regular feature of Linux this year. Furthermore, 1394b buses 
work optimally already without gap count optimization (except my card 
which is buggy with 1394b BOSS arbitration which is why I forced it to 
use 1394a-style arbitration).

Filesystems are ReiserFS mounted with notail,noatime. Copy tests were 
made with an ST340083 at onboard IDE as source disk. The system has 
512MB RAM, is based on VIA KM266 and was only lightly busy during the 
tests. All results are averages of 5 successive tests. The results are 
given in the order
"serialize_io=0 | serialize_io=1 | serialize_io=1/serialize_io=0".

hdparm -tT  (raw block read)
----------
d1)  29 MB/s | 26 MB/s | 92%
d2)  52 MB/s | 36 MB/s | 69%
d3)  35 MB/s | 33 MB/s | 96%

copy a 700 MB file from IDE to SBP-2  (filesystem write, big file)
------------------------------------
d1)  18 MB/s | 17 MB/s | 95%
d2)  25 MB/s | 18 MB/s | 71%
d3)  23 MB/s | 23 MB/s | 97%

untar Linux source from IDE to SBP-2  (filesystem write, small files)
------------------------------------
d1)   9 MB/s |  8 MB/s | 87%
d2)  14 MB/s | 10 MB/s | 76%
d3)  15 MB/s | 14 MB/s | 95%

Conclusion: The question whether to use serialize_io=0 or =1 is not that 
important for S400 disks. But it has considerable impact on S800 disks. 
(Well, at least that is the picture with my three 3.5" disks with 
well-behaved bridges.)

Now there is only one fact missing for a qualified decision on the best 
default value for serialize_io: What percentage of available SBP-2 disks 
requires serialize_io=1 in order to work without dismal performance, or 
even to work at all? --- Alas nobody can answer that.

Any opinions about whether we should switch the serialization parameter 
to a more conservative default of 1? (Thus accommodating substandard 
firmwares but accepting big performance losses with S800 disks, 
Windows-style?)

Other random ideas:
  - automatically switch to serialized I/O if a certain number of
    commands had to be aborted (although I do not know yet whether this
    can be tuned while the scsi_host is already in action)
  - switch to serialized I/O based on a blacklist of known bad firmwares
    (hard to make it specific to firmwares, maintenance nightmare, and
    not very useful to end users)
-- 
Stefan Richter
-=====-=-=-= =--= =---=
http://arcgraph.de/sr/



