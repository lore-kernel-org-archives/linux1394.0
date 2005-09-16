Message-ID: <432AB941.5090509@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Firewire HD Enclosure using Genesys chip
References: <432A8EDE.7010407@users.sourceforge.net>
In-Reply-To: <432A8EDE.7010407@users.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 05:22:34 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Mike wrote:
> I'm running kernel 2.6.11.4-21.9 from SuSE 9.3.
> 
> Has anyone else had this problem?

Yes. (Not I myself but a number of other people.)

> The device takes DAYS to do anything 
> useful (and mostly something else dies in the process). To solve 
> different problem - where everything really locked up - I've added 
> "options sbp2 sbp2_serilize_io=1" to modules.conf.

This would be correct for Linux 2.4 (although ineffective because 
serialization is already the default there). Under Linux 2.6, add 
"options sbp2 serialize_io=1" to modprobe.conf, not modules.conf.

NB, some distros use /etc/modprobe.d/several_config_files instead of 
/etc/modprobe.conf. If you created /etc/modprobe.conf, everything under 
/etc/modeprobe.d/ would be completely ignored. So take care and use 
/etc/modprobe.d/file_of_your_choice instead of /etc/modprobe.conf if 
your distro works this way.

Either way, modules.conf is ignored under Linux 2.6, and the parameter 
is now called serialize_io. There will be an according message in the 
syslog if sbp2 was loaded with serialization enforced. That way you will 
see whether you got the config file right.

> Now I get an endless list of:
> 
> scsi3: destination target 0, lun 0
> command: Write (10): 2a .. .. .. .. .. ..
> ieee1394: sbp2: aborting sbp2 command
> 
> Which eventually stops when the "work" is complete or I run out of 
> patience.

In case the corrected serialize_io parameter would still not help, try 
running the disk with CFQ scheduler:
echo cfq > /sys/block/sda/queue/scheduler
Or add elevator=cfq to the bootloader's kernel parameter line.

Both workarounds, which may or may not help, are also documented in the 
(still offline) FAQ at www.linux1394.org.

> This device works FINE under Windows XP !!!!!

On the same machine or a different one?

Note to the fellow linux1394-devel subscribers: I plan to run systematic 
performance tests on a current Linux 2.6 release with my SBP-2 HDDs and 
CD-ROMs in order to find out what the real performance hit of 
serialize_io=1 is (in block I/O, in filesystem I/O, without and with gap 
count optimization, on 1394a and 1394b, maybe also with different I/O 
schedulers). Then we should decide whether it's tolerable to make 
serialize_io=1 the default in order to interoperate better with picky 
firmwares. I do not know though how soon I will be able to do this.
-- 
Stefan Richter
-=====-=-=-= =--= =----
http://arcgraph.de/sr/



