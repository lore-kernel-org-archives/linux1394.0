Date: Mon, 4 Jan 2010 12:57:44 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [Bug 14981] New: Kernel 2.6.32 defeats external FireWire disk
	power management
Message-Id: <20100104125744.63932bba.billfink@mindspring.com>
In-Reply-To: <4B41AF13.4020207@s5r6.in-berlin.de>
References: <bug-14981-4803@http.bugzilla.kernel.org/>
	<4B41AF13.4020207@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: multipart/mixed;
	boundary="Multipart=_Mon__4_Jan_2010_12_57_44_-0500_GDf_o7JViU0jYqWt"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: bugzilla-daemon@bugzilla.kernel.org, linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

--Multipart=_Mon__4_Jan_2010_12_57_44_-0500_GDf_o7JViU0jYqWt
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Not as a fix, but a possible workaround:

I have the following in my /etc/rc.local file to cause my external
Firewire disk to spin down on inactivity:

/usr/local/sbin/autospindown sdb 3600 300 &

This checks every 5 minutes to see if the disk has been inactive
for 1 hour, and if so spins the disk down.  The autospindown
script requires the sdparm utility (which is part of the sdparm
RPM on FC11).

Here is the autospindown shell script (I don't remember where
I got it from):

--------------------------------------------------------------------------------
#!/bin/sh

disk=$1
interval=$2
delta=$3

state=`grep -w $disk /proc/diskstats`
count=$interval
up=1

while [ true ]; do
    sleep $delta
    count=$(($count-$delta))
    newstate=`grep -w $disk /proc/diskstats`
    if [ "$state" = "$newstate" ]; then
	if [ $count -le 0 ]; then
	    count=$interval
	    if [ $up = 1 ]; then
		#echo -e "spin-down\t" `date`
		sync
		state=`grep -w $disk /proc/diskstats`
		sdparm --command=stop -f /dev/$disk > /dev/null 2>&1
		up=0
	    fi
	fi
    else
	#echo -e "drive is up\t" `date`
	count=$interval
	state="$newstate"
	up=1
    fi
done
--------------------------------------------------------------------------------

I hope this helps.

						-Bill



On Mon, 04 Jan 2010, Stefan Richter wrote:

> bugzilla-daemon@bugzilla.kernel.org wrote:
> [...]
> > since it works fine
> > using USB, it's not the filesystem layer.  So the only thing I can conceive of
> > is that the kernel firewire driver is performing some OTHER (non read/write)
> > access to the drive that is keeping the controller from powering down the disk.
> [...]
> > Unfortunately, as far as I can tell, the Linux kernel is doing something
> > actively to defeat it.
> 
> Preliminary reply before I look further into it:
> 
> No, the kernel most definitely does not do anything like that.  Not the
> SCSI subsystem, and less so the FireWire subsystem.  The latter is only
> a fairly thin layer that encapsulates SCSI requests into FireWire
> packets on command of the SCSI subsystem.  There is some asynchronism at
> the kernel's filesystem layer (write caching and cache flushing,
> read-ahead...), but this layer on the other hand is, for all practical
> purposes, unaware of the particular hardware buses, transport protocols,
> even command sets that are used to access a disk.
> 
> At most, the kernel is doing something "passively", i.e. is doing
> something differently from Windows (AFAIK current OS X versions spin
> FireWire disks down _actively_, so this is no 1:1 comparison), and is
> presenting the disk to userspace differently when attached at USB in
> contrast to FireWire.
> 
> I.e. the issue is caused either by userland or by firmware.  We need to
> find out whether the kernel
> 
> [...]
> > Lots of people have reported problems with external drives not spinning down. 
> 
> Ironically, a number of other people have reported problems with some
> FireWire disks that do implement their own auto-spin-down scheme because
> their firmware is buggy WRT spin up at next access.  My impression is
> that a majority of firmware programmers who implement this get it _wrong_.
> 
> I do not have a WD FireWire disk enclosure myself.  I will go through my
> stash of FireWire disks that I remember to spin down themselves (two
> based on the rather rare Texas Instruments StorageLynx bridge chip,
> perhaps one or two others based on other FireWire-to-IDE bridge chips
> which I use rarely nowadays).  Perhaps there was some kind of regression
> in newer kernel/userspace which I missed.  (I use Gentoo with vanilla
> kernel.)
> 
> [...]
> > There's literally no system activity to the disk, demonstrated by
> > the fact that it spins down fine when connected via USB (and it gets the same
> > device node and mount point when I use USB, so the conditions are the same).
> 
> The conditions are not 100% the same:
>   - On the Linux host, sysfs attributes and consequently information
>     provided by hal to userspace differ between USB disks and FireWire
>     disks.
>   - On the bridge in the disk enclosure, the USB part and the FireWire
>     part are run by entirely different firmwares.
> 
> Timothy,
> what is the exact model number from WD?  (If you reply by mail, include
> "Cc: linux1394-devel@lists.sourceforge.net" please.)
> 
> Also, one test which you can do on your side:  Check whether
> auto-spin-down behaviour differs between old FireWire kernel drivers and
> new ones, i.e. the modules
>     ohci1394 + ieee1394 + sbp2 ( = old 1394 stack)
> versus
>     firewire-ohci + firewire-core + firewire-sbp2 ( = new 1394 stack).
> You can see the old and new stack as separate options in the kernel
> configurator's IEEE 1394 menu.  You can build and install both stacks
> and explicitly load the desired one with
> 	# modprobe -r ohci1394 firewire-ohci
> 	# modprobe ohci1394
> or
> 	# modprobe -r ohci1394 firewire-ohci
> 	# modprobe firewire-ohci
> respectively.  You can also prevent automatic module loading of one or
> both stacks, as hinted in the configuration help texts or described
> here:  http://ieee1394.wiki.kernel.org/index.php/Juju_Migration
> Or install only one of the two stacks at a time if you are unsure about
> a dual stack installation.
> 
> Furthermore, when you have the new drivers running, please
> # echo 3 > /sys/module/firewire_ohci/parameters/debug
> before an idle period and watch /var/log/messages or dmesg.  That way
> you can check whether there is any FireWire traffic at all at that time.
> # echo 0 > /sys/module/firewire_ohci/parameters/debug
> disables this logging when you don't need it anymore.  (The old 1394
> drivers do not have such a logging facility that can be switched on and
> off at runtime.)

--Multipart=_Mon__4_Jan_2010_12_57_44_-0500_GDf_o7JViU0jYqWt
Content-Type: application/octet-stream;
 name="autospindown"
Content-Disposition: attachment;
 filename="autospindown"
Content-Transfer-Encoding: base64

IyEvYmluL3NoCgpkaXNrPSQxCmludGVydmFsPSQyCmRlbHRhPSQzCgpzdGF0ZT1gZ3JlcCAtdyAk
ZGlzayAvcHJvYy9kaXNrc3RhdHNgCmNvdW50PSRpbnRlcnZhbAp1cD0xCgp3aGlsZSBbIHRydWUg
XTsgZG8KICAgIHNsZWVwICRkZWx0YQogICAgY291bnQ9JCgoJGNvdW50LSRkZWx0YSkpCiAgICBu
ZXdzdGF0ZT1gZ3JlcCAtdyAkZGlzayAvcHJvYy9kaXNrc3RhdHNgCiAgICBpZiBbICIkc3RhdGUi
ID0gIiRuZXdzdGF0ZSIgXTsgdGhlbgoJaWYgWyAkY291bnQgLWxlIDAgXTsgdGhlbgoJICAgIGNv
dW50PSRpbnRlcnZhbAoJICAgIGlmIFsgJHVwID0gMSBdOyB0aGVuCgkJI2VjaG8gLWUgInNwaW4t
ZG93blx0IiBgZGF0ZWAKCQlzeW5jCgkJc3RhdGU9YGdyZXAgLXcgJGRpc2sgL3Byb2MvZGlza3N0
YXRzYAoJCXNkcGFybSAtLWNvbW1hbmQ9c3RvcCAtZiAvZGV2LyRkaXNrID4gL2Rldi9udWxsIDI+
JjEKCQl1cD0wCgkgICAgZmkKCWZpCiAgICBlbHNlCgkjZWNobyAtZSAiZHJpdmUgaXMgdXBcdCIg
YGRhdGVgCgljb3VudD0kaW50ZXJ2YWwKCXN0YXRlPSIkbmV3c3RhdGUiCgl1cD0xCiAgICBmaQpk
b25lCg==

--Multipart=_Mon__4_Jan_2010_12_57_44_-0500_GDf_o7JViU0jYqWt--



