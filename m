Message-ID: <4B41AF13.4020207@s5r6.in-berlin.de>
Date: Mon, 04 Jan 2010 10:04:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14981] New: Kernel 2.6.32 defeats external FireWire disk
	power management
References: <bug-14981-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-14981-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

bugzilla-daemon@bugzilla.kernel.org wrote:
[...]
> since it works fine
> using USB, it's not the filesystem layer.  So the only thing I can conceive of
> is that the kernel firewire driver is performing some OTHER (non read/write)
> access to the drive that is keeping the controller from powering down the disk.
[...]
> Unfortunately, as far as I can tell, the Linux kernel is doing something
> actively to defeat it.

Preliminary reply before I look further into it:

No, the kernel most definitely does not do anything like that.  Not the
SCSI subsystem, and less so the FireWire subsystem.  The latter is only
a fairly thin layer that encapsulates SCSI requests into FireWire
packets on command of the SCSI subsystem.  There is some asynchronism at
the kernel's filesystem layer (write caching and cache flushing,
read-ahead...), but this layer on the other hand is, for all practical
purposes, unaware of the particular hardware buses, transport protocols,
even command sets that are used to access a disk.

At most, the kernel is doing something "passively", i.e. is doing
something differently from Windows (AFAIK current OS X versions spin
FireWire disks down _actively_, so this is no 1:1 comparison), and is
presenting the disk to userspace differently when attached at USB in
contrast to FireWire.

I.e. the issue is caused either by userland or by firmware.  We need to
find out whether the kernel

[...]
> Lots of people have reported problems with external drives not spinning down. 

Ironically, a number of other people have reported problems with some
FireWire disks that do implement their own auto-spin-down scheme because
their firmware is buggy WRT spin up at next access.  My impression is
that a majority of firmware programmers who implement this get it _wrong_.

I do not have a WD FireWire disk enclosure myself.  I will go through my
stash of FireWire disks that I remember to spin down themselves (two
based on the rather rare Texas Instruments StorageLynx bridge chip,
perhaps one or two others based on other FireWire-to-IDE bridge chips
which I use rarely nowadays).  Perhaps there was some kind of regression
in newer kernel/userspace which I missed.  (I use Gentoo with vanilla
kernel.)

[...]
> There's literally no system activity to the disk, demonstrated by
> the fact that it spins down fine when connected via USB (and it gets the same
> device node and mount point when I use USB, so the conditions are the same).

The conditions are not 100% the same:
  - On the Linux host, sysfs attributes and consequently information
    provided by hal to userspace differ between USB disks and FireWire
    disks.
  - On the bridge in the disk enclosure, the USB part and the FireWire
    part are run by entirely different firmwares.

Timothy,
what is the exact model number from WD?  (If you reply by mail, include
"Cc: linux1394-devel@lists.sourceforge.net" please.)

Also, one test which you can do on your side:  Check whether
auto-spin-down behaviour differs between old FireWire kernel drivers and
new ones, i.e. the modules
    ohci1394 + ieee1394 + sbp2 ( = old 1394 stack)
versus
    firewire-ohci + firewire-core + firewire-sbp2 ( = new 1394 stack).
You can see the old and new stack as separate options in the kernel
configurator's IEEE 1394 menu.  You can build and install both stacks
and explicitly load the desired one with
	# modprobe -r ohci1394 firewire-ohci
	# modprobe ohci1394
or
	# modprobe -r ohci1394 firewire-ohci
	# modprobe firewire-ohci
respectively.  You can also prevent automatic module loading of one or
both stacks, as hinted in the configuration help texts or described
here:  http://ieee1394.wiki.kernel.org/index.php/Juju_Migration
Or install only one of the two stacks at a time if you are unsure about
a dual stack installation.

Furthermore, when you have the new drivers running, please
# echo 3 > /sys/module/firewire_ohci/parameters/debug
before an idle period and watch /var/log/messages or dmesg.  That way
you can check whether there is any FireWire traffic at all at that time.
# echo 0 > /sys/module/firewire_ohci/parameters/debug
disables this logging when you don't need it anymore.  (The old 1394
drivers do not have such a logging facility that can be switched on and
off at runtime.)
-- 
Stefan Richter
-=====-==-=- ---= --=--
http://arcgraph.de/sr/



