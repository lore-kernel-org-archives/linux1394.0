From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe ieee1394 disable_irm=1"
Message-ID: <20051115182750.GA3417@localhost>
References: <20051113235642.37d64de1.akpm@osdl.org> <4378F688.5000405@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4378F688.5000405@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 15 10:29:05 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Hi Stefan

The most important first, and very short: Reverting the
ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
helps.

That is: No matter whether I disable with this new kernel IRM for
ieee1394 or not, the SCSI disk seems to get mounted successfully in
both instances: I'm sorry to say that. But at least it seems we know
now where to start from here ... :)

Then, in no way less important: Thanks a lot for your speedy
response. I'll try to top that as good as I can ... :)

More details - and please forgive me being a bit more verbose than
necessary perhaps: I'll simply try to make sure I didn't screw up the 2 tests
following by that:

So I reverted your 
ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
as you wrote, compiled a completely new kernel image with a new modules
directory for that version, and then installed it all.

Furthermore I switched off the ieee1394 driver-loading options like so:

/etc/modutils/local:
................................
#options ieee1394 disable_irm=1

..................................

/etc/modprobe.d/local:
.........................
#options ieee1394 disable_irm=1

.....................................


Then, at some point when rebooting the system with the above settings and the new
kernel I switched on the scsi disk connected via firewire to the machine.

You find the /var/log/kern.log for this latter boot on
<www.wolfgangpfeiffer.com/kern.log.20051115.from.2.6.14.1-ieee1394-patch-reversed.txt>


Following the above I did a second test with disable_irm=1 

Steps: 

xterm output, with root being logged in: Please note that every time I
hit the <ENTER> key, the current system time is written to the
following new prompt: The latter might help for the logs for the time
following that I posted to my site ..


-----------------------------------------
[root@ 17:52:59]# mount
/dev/hda4 on / type ext3 (rw,errors=remount-ro,commit=0)
/dev/hda5 on /home type ext3 (rw,commit=0)
proc on /proc type proc (rw)
sysfs on /sys type sysfs (rw)
devpts on /dev/pts type devpts (rw,gid=5,mode=620)
tmpfs on /dev/shm type tmpfs (rw)
usbfs on /proc/bus/usb type usbfs (rw)
tmpfs on /dev type tmpfs (rw,size=10M,mode=0755)
/dev/sda2 on /media/bootstrap type hfs (rw,noexec,nosuid,nodev,noatime,uid=1000,
gid=1000)
/dev/sda4 on /media/ieee1394disk type ext3 (rw,noexec,nosuid,nodev)
[root@ 18:16:35]# umount /media/ieee1394disk 
[root@ 18:16:58]# umount /media/bootstrap    
[root@ 18:17:02]# mount
/dev/hda4 on / type ext3 (rw,errors=remount-ro,commit=0)
/dev/hda5 on /home type ext3 (rw,commit=0)
proc on /proc type proc (rw)
sysfs on /sys type sysfs (rw)
devpts on /dev/pts type devpts (rw,gid=5,mode=620)
tmpfs on /dev/shm type tmpfs (rw)
usbfs on /proc/bus/usb type usbfs (rw)
tmpfs on /dev type tmpfs (rw,size=10M,mode=0755)
[root@ 18:17:14]# lsmod | grep 1394
eth1394                20552  0 
ohci1394               44980  0 
ieee1394              425392  3 sbp2,eth1394,ohci1394
[root@ 18:19:09]# rmmod eth1394 ohci1394 sbp2 ieee1394 
[root@ 18:19:52]# lsmod | grep 1394
[root@ 18:19:55]# lsmod | grep sbp2
[root@ 18:20:02]# 
--------------------------


Now switching off firewire bus power for the scsi disk with a button
on the firewire case where the harddisk is installed to. Again root in
the xterm:


---------------------------------------------
[root@ 18:29:09]# modprobe ieee1394 disable_irm=1
[root@ 18:29:25]# lsmod | grep 1394
ieee1394              425392  0 
[root@ 18:29:35]# modprobe ohci1394              
[root@ 18:30:07]# lsmod | grep 1394
eth1394                20552  0 
ohci1394               44980  0 
ieee1394              425392  2 eth1394,ohci1394


[root@ 18:30:09]# modprobe sbp2 
[root@ 18:30:22]# lsmod | grep 1394
eth1394                20552  0 
ohci1394               44980  0 
ieee1394              425392  3 sbp2,eth1394,ohci1394
[root@ 18:33:45]#
-----------------------------------------


Now (at about 18:39 system time) powering on again DC (I think it's
DC, not being sure on that last one ... :) to the SCSI disk via the
Firewire bus: It seems it worked, i.e. the fire wire disk was
automatically mounted via (probably) Gnome (?: Question mark because
the disk icon didn't show on the Gnome Desktop ... but the latter
simply might be the result of a Gnome bug ... or perhaps it was
udev/hotplug that mounted the disk ... don't know ... :)


As root:
------------------------------------------
[root@ 18:40:49]# mount
/dev/hda4 on / type ext3 (rw,errors=remount-ro,commit=0)
/dev/hda5 on /home type ext3 (rw,commit=0)
proc on /proc type proc (rw)
sysfs on /sys type sysfs (rw)
devpts on /dev/pts type devpts (rw,gid=5,mode=620)
tmpfs on /dev/shm type tmpfs (rw)
usbfs on /proc/bus/usb type usbfs (rw)
tmpfs on /dev type tmpfs (rw,size=10M,mode=0755)
/dev/sda2 on /media/bootstrap type hfs (rw,noexec,nosuid,nodev,uid=1000,gid=1000)
/dev/sda4 on /media/scsidisk type ext3 (rw,noexec,nosuid,nodev)
[root@ 18:43:50]#
---------------------------------------

The log of what was happening the last minutes is on
<http://www.wolfgangpfeiffer.com/kern.log.with.disabled.irm.txt>

Please let me know if you think I could be helpful in one way or more.

Thanks a lot for your time.

Best Regards
Wolfgang

Oh yes: Nearly forgot it:

$ zgrep IEEE1394_VERBOSEDEBUG /proc/config.gz 
CONFIG_IEEE1394_VERBOSEDEBUG=y

$ uname -a
Linux debby 2.6.14.1-ieee1394-patch-reversed #1 Tue Nov 15 16:26:36 CET 2005 ppc GNU/Linux



On Mon, Nov 14, 2005 at 09:41:44PM +0100, Stefan Richter wrote:
> [ ... ]
> 
> Wolfgang, could you configure the 1394 drivers for "Excessive debugging 
> output" and send syslogs of sessions with and without disable_irm=1? 
> Such logs tend to be big, so you should put them on a web or FTP site 
> or, as last resort, send them to me off list.
> 
> Also, please remove the above mentioned patch from Linux 2.6.14.1 and 
> see if it works like 2.6.12 again: 
> ftp://ftp.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.14-rc2/2.6.14-rc2-mm2/broken-out/ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
> I.e.
> # cd linux-2.6.14.1
> # patch -R -p1 < 
> ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
> # make modules modules_install
> 
> [...]
> >This issue being ppc specific?
> 
> Most certainly not.

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



