Message-Id: <200210202328.g9KNS8bi031335@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 16:29:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 20 Oct, I wrote:
> I'll do more tests with the hub and performance comparisons
> between the old and new sbp2 driver

So I did a quick and dirty test.

kernel 2.4.19, gcc-2.95.3, P266MMX notebook,
OHCI CardBus card, 6-port hub
1. TI StorageLynx + old IBM 4GB 2.5" hdd,
   one fat32 partition populated with 2.3GB in 16 big files
2. Oxford 911 + new Maxtor 120GB 3.5" hdd
   one fresh, empty reiserfs partition
3. internal IBM 10GB 2.5" ide hdd,
   swap partition + reiserfs boot/root partition

- copying everything from 1 to 2 ("time cp -pr...")

        ieee1394-579    ieee1394-627
real    10m10.560s      9m19.016s
user    0m4.100s        0m4.510s
sys     3m54.000s       4m8.800s

- copying 41kB in 3648 files from 3 to 2

        ieee1394-579    ieee1394-627
real    0m19.519s       0m36.956s
user    0m0.500s	0m0.350s
sys     0m7.270s	0m6.380s

- the same, but from /dev/shm to 2

        ieee1394-579    ieee1394-627
real    0m15.682s       0m14.617s
user    0m0.610s	0m0.480s
sys     0m7.230s	0m7.460s

The partition of disk 2 was wiped out before each run. I did not
calm the system completely down (stayed in multiuser/x11 runlevel)
which caused certainly some measurement errors.
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/




