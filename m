Message-ID: <4B4393A4.6040402@s5r6.in-berlin.de>
Date: Tue, 05 Jan 2010 20:31:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14981] Kernel 2.6.32 defeats external FireWire disk power
	management
References: <bug-14981-4803@http.bugzilla.kernel.org/>
	<201001050254.o052sYX9016665@demeter.kernel.org>
In-Reply-To: <201001050254.o052sYX9016665@demeter.kernel.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

(excuse the full quote, it's for the linux1394-devel mailinglist)

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=14981
> 
> 
> 
> 
> 
> --- Comment #8 from Timothy Miller <theosib@gmail.com>  2010-01-05 02:54:30 ---
> I apologize in advance if I leave anything out.  Don't hesitate to ask.
> 
> The model name is "WD5000H1CS-00"

( = MyDisk Home Edition, USB 2.0/ FireWire 400/ eSATA,
http://support.wdc.com/product/install.asp?groupid=111)

> I did:
> # echo 3 > /sys/module/firewire_ohci/parameters/debug
> Then connected the drive and mounted the volume.  Then I set a timer.  Lo and
> behold after about 11 minutes 45 seconds, it spun down.  It never did that
> before connected to the Linux box.  The last time I connected it by FireWire, I
> came back 2 hours later, and it was still spinning.  (And it was hot, so it
> hadn't just spun up.)  I tested this a few times, so I don't know what's
> changed.  I guess I would say that whatever is causing the trouble isn't 100%
> consistent.  I'll add the relevant parts of the log as an attachment.  I'll try
> a few more times later to see if I can get it to spin down or not.  But that
> script that was kindly provided may be my work-around to this inconsistency.
> 
> If I get it to not spin down again with the newer stack, then I'll try the old
> stack.
> 
> 
> When connected by FireWire:
> # cat /sys/class/block/sdc/removable
> 0 
> 
> When connected by USB:
> # cat /sys/class/block/sdc/removable
> 0

OK.  These are the proper values, so the issue lies somewhere else.

> I did:
> # sdparm --command=stop -f /dev/sdc
> 
> The first time, the drive just made a funny noise but kept spinning.  So I
> tried it again.  It spun down.  It would appear that some of my research is
> wrong.  This drive DOES support spinning down via FireWire command.
> 
> I tried:
> # sg_start --stop --pc=3 /dev/sdc
> 
> I got the same results.  Funny noise the first time, success the second.
> 

This is a hint at buggy firmware.  These commands should stop the disk
at their first run, not at the second.  Apparently the firmware
programmers never tested that themselves, or they hacked something up
which just so works with a different HDD mechanism but not the
particular HDD which is built into your enclosure.  Whether this is
connected with the actual bug at hand (auto spin-down not working) is an
open question though.

> 
> --- Comment #9 from Timothy Miller <theosib@gmail.com>  2010-01-05 02:55:13 ---
> Created an attachment (id=24437)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=24437)
> /var/log/messages portion pertaining to firewire

Interesting, they implement an enclosure services logical unit, in
addition to the usual block device logical unit.  Perhaps this logical
unit is used to drive the capacity gauge which the WD5000H1CS-00 manual
mentions.

But I do not see any hint to a problem source in the log.

> 
> --- Comment #10 from Timothy Miller <theosib@gmail.com>  2010-01-05 15:00:28 ---
> Ok.  I was kinda baffled as to why I had found that the drive would spin down
> after 11.75 minutes, which was inconsistent with what I'd seen earlier.  Maybe
> something had changed?  But then I looked at it this morning, after no activity
> over night, and the disk was spinning (and accessible, so no funny hanging or
> anything).  Just in case, it had just spun up, I set a timer.  15 minutes
> later, it was still spinning, but I could find no activity.
> 
> So what I've done is manually spun it down (sdparm) and turned on debugging. 
> I'm not going to access the drive (intentionally), and I'll see if anything
> happens between now and like tomorrow.
> 
> I'm starting to feel that this isn't a Linux problem at all but really screwy
> firmware, and that script posted here is the solution.
> 
> Also, I had wondered why I could get it to spin down after 10 minutes initially
> when I wasn't able to do that before.  I had never before used this drive in
> USB mode.  One of you guys mentioned that the firmwares for USB and FireWire
> are separate.  So maybe the USB firmware is better, and when I used it for the
> first time, it programmed something nonvolatile into the drive that persisted
> when I later connected it by FireWire.  That would account for the spindown, so
> now we just have to figure out the cause of the spurious spinup.
> 

Sounds all rather random.

By the way, I just now discovered another way in the SCSI specs to
control power conditions of devices.  This involves writing to the
so-called Power Condition mode page and can be done with sdparm or with
sg_wr_mode from sg3_utils.  The Power Condition mode page contains timer
fields which specify the idle period before the device shall enter a low
power state.

"sg_modes -a /dev/sdX" lists all mode pages which a device supports.
Support of Power Condition mode page is not mandatory.
-- 
Stefan Richter
-=====-==-=- ---= --=-=
http://arcgraph.de/sr/



