Date: Sat, 1 Jun 2013 15:10:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_sbp2 (solved)
Message-ID: <20130601151053.31bcf4c0@stein>
In-Reply-To: <641a56688770fe1d26474d9132aac52c.squirrel@www.dirwiz.net>
References: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
	<20130429210536.7e006803@stein>
	<6f72ac39eb83f2835cb986629d38c646.squirrel@www.dirwiz.net>
	<641a56688770fe1d26474d9132aac52c.squirrel@www.dirwiz.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
Cc: Kristian =?UTF-8?B?SMO4Z3Ni?= =?UTF-8?B?ZXJn?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On May 19 Eric Nichols (DirWiz) wrote:
> On Tue, May 7, 2013 8:52 pm, Eric Nichols (DirWiz) wrote:
[...]
> > the machine is in production and I needed it to reboot.
> > Below is a console session of a warm boot.  If I
> > power down both the server and drobo this won't happen.
[...]
> > Loading, please wait...
> > [   12.140033] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   12.212850] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   17.412049] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   17.484829] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   22.684032] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   22.756827] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   27.956049] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   28.028830] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   33.228031] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   33.300825] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > Gave up waiting for root device.  Common problems:
> >  - Boot args (cat /proc/cmdline)
> >    - Check rootdelay= (did the system wait long enough?)
> >    - Check root= (did the system wait for the right device?)
> >  - Missing modules (cat /proc/modules; ls /dev)
> > ALERT!  /dev/disk/by-uuid/40897285-a7e5-4c33-a979-dc1e5118182c does not exist.
> >  Dropping to a shell!
> > Rebooting automatically due to panic= boot argument
> > [   38.500044] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> > [   38.572822] firewire_sbp2: fw1.0: failed to login to LUN 0000
> >
> >
> > BusyBox v1.20.2 (Debian 1:1.20.0-7) built-in shell (ash)
> > Enter 'help' for a list of built-in commands.
> >
> > /bin/sh: can't access tty; job control turned off
> > (initramfs) modprobe -r firewire_sbp2
> > (initramfs) modprobe firewire_sbp2
> > (initramfs) [  159.520050] firewire_sbp2: fw1.0: orb reply timed out,
> > rcode=0x11
> > [  159.592831] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> >
> > (initramfs) exit
> > INIT: version 2.88 booting
> > [info] Using makefile-style concurrent boot in runlevel S.
> > <<snip>>
> 
> Going back through my notes I believe I've missed something.  workarounds=0x10
> does actually work.  I just wasn't enabling it.  Once I figured this out
> things work much better.. Here are the steps I used on my Debian system:
> 
> Create /etc/modprobe.d/firewire_sbp2.conf
> options firewire_sbp2 workarounds=0x10
> 
> Enter the following command to add it to the boot image:
> update-initramfs -u
> 
> Add the following to your boot kernel options:
> rootdelay=30
> 
> rootwait won't work if you have other volumes that need to mount at boot.
> 
> To see if the parameter was set after boot:
> cat /sys/module/firewire_sbp2/parameters/workarounds

Thanks for figuring all this out on your own and for the detailed write-up
for the benefit of others.

Normally I would ask for certain device identifiers at this point, and add
a corresponding entry to the workarounds table in firewire-sbp2.  But in
this case, the workaround which you found is evidently not complete:

workarounds=0x10 alias SBP2_WORKAROUND_DELAY_INQUIRY inserts a pause after
successful SBP-2 login/ before the first attempt of SCSI access (with the
first SCSI request being an INQUIRY command).  But in the log which you
posted on May 7, already the SBP-2 Login timed out.  I.e. there are
apparently different ways in which the Drobo fails, and workarounds=0x10
addresses only one of them.

There is another important point to look into though:  Cold boot of PC and
Drobo is fine while warm boot is not.  A likely cause for this may be the
PC's initiating disk spin-down during "soft" shutdown, in one of these
ways:
  - Perhaps the Drobo's firmware is confused by the START STOP UNIT
    command that the kernel sends during shutdown.
  - Perhaps the Drobo's firmware is confused if its link layer is fully
    powered but the attached disks are in a powered-down state (as opposed
    to the power-on sequence of the Drobo when the firmware should be
    prepared for having to spin up the disks and wait for them to become
    ready).

I made spin-down the default at suspend and at shutdown in Linux 2.6.27:
http://git.kernel.org/linus/82f06e861176  (former linux1394 drivers)
http://git.kernel.org/linus/2635f96f9086  (current firewire drivers)

Some SBP-2 device firmwares need a special set of arguments in the START
STOP UNIT command for it to function or to prevent an outright firmware
crash:
http://git.kernel.org/linus/3719122a520a  (former linux1394 drivers)
http://git.kernel.org/linus/ffcaade3109c  (current firewire drivers)

So, perhaps the Drobo actually needs workarounds=0x20 alias
SBP2_WORKAROUND_POWER_CONDITION, or an entirely new kind of combination of
START STOP UNIT command arguments.

Or perhaps you need to let the kernel skip the START STOP UNIT altogether
during shutdown.  You can force this by
# echo 0 > /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_start_stop
if the Drobo is the only FireWire disk, or by
# for x in /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_start_stop; do echo 0 > $x; done
if you have multiple FireWire disks.

Note that either one of enabling SBP2_WORKAROUND_POWER_CONDITION or
disabling manage_start_stop influences kernel behavior at shutdown (and
at suspend), _not_ the kernel's behavior at startup.  Which means that
you will see whether one of these works or not only by these sequences:

  a) testing SBP2_WORKAROUND_POWER_CONDITION:
	- remove all your previous delay-based workarounds from the initrd
	- add firewire_sbp2 workarounds=0x20 to the initrd
	- shutdown and startup and see what happens

  b) testing manage_start_stop=0:
	- remove the delay-based workarounds from the initrd
	- optionally remove SBP2_WORKAROUND_POWER_CONDITION from initrd
	  (This step is unnecessary because once manage_start_stop is off,
	  the kernel will not emit START STOP UNIT anymore.  There are
	  still ways to send START STOP UNIT from userspace, but this is
	  of no importance here either.)
	- perform the echo 0 > ... as described above
	- shutdown and startup and see what happens
-- 
Stefan Richter
-=====-===-= -==- ----=
http://arcgraph.de/sr/



