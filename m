Message-ID: <432B175F.6040003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Firewire HD Enclosure using Genesys chip
References: <432A8EDE.7010407@users.sourceforge.net> <432AB941.5090509@s5r6.in-berlin.de> <200509161452.23620.Andreas.Klauer@metamorpher.de>
In-Reply-To: <200509161452.23620.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 12:06:17 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Andreas Klauer wrote:
> On Friday 16 September 2005 14:23, Stefan Richter wrote:
>> I plan to run systematic
>> performance tests on a current Linux 2.6 release with my SBP-2 HDDs and
>> CD-ROMs in order to find out what the real performance hit of
>> serialize_io=1 is (in block I/O, in filesystem I/O, without and with gap
>> count optimization, on 1394a and 1394b, maybe also with different I/O
>> schedulers). Then we should decide whether it's tolerable to make
>> serialize_io=1 the default in order to interoperate better with picky
>> firmwares. I do not know though how soon I will be able to do this.
> 
> Without serialize_io=1, I get sbp2 aborts too (only during big file 
> transfers; benchmarking (hdparm -Tt) works okay). So I don't know if this 
> counts, but there is hardly any difference in speed for me. (It's around 
> 15MB/s all the time, give or take a MB/s). The disk is a Seagate Barracuda 
> IV 80GB, in an Oxford 911 Dual-Bay enclosure. On internal IDE, the same 
> disk makes about 30-40MB/s.

15 MB/s is too little if it is what hdparm reports. More than 20 MB/s 
are usually measured on S400 attached harddisks, except old 2.5" disks. 
15 MB/s are OK though if it went through a filesystem.

So if this value is from hdparm, then your disk does not count when 
surveying sbp2 performance tunables, and vice versa. :-)

> Much bigger difference seems to be caused by kernel versions. Older 2.6 
> kernels are faster for me.

I think you are right with this but I never kept book about it. Nor kept 
I up regularly with what happened in scsi (let alone block I/O) layers 
and how it might affect SBP-2 performance.

> As well as nice levels... running hdparm at 
> nice level -15 adds 1-2 MB/s for some reason, even if there isn't anything 
> worth mentioning running in the background.
> 
> Would it be possible to choose the default value for serialize_io in the 
> kernels menuconfig? This way it would be available for everyone without 
> having to find out about hidden kernel parameters first. This is done for 
> some other drivers which have workarounds too (I remember seeing a 
> menuconfig option to avoid DriveReady SeekComplete errors or whatever).

It's a valid idea. However the kernel configurator's purpose is not to 
stand in for a documentation system IMO.

A pro pos documentation. I just searched for "aborting sbp2 command" in 
Google and found to my surprise that it turns up much uncertainty and 
hardly any pointers to correct answers, as far as this class of problems 
can be answered correctly. Therefore I (if nobody else) will take care 
of the issue of the serialize_io default value as soon as I got sbp2 
hot-unplugging resolved for Linux 2.6.14.
-- 
Stefan Richter
-=====-=-=-= =--= =----
http://arcgraph.de/sr/



