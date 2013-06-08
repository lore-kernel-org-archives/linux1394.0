Message-ID: <dab533214e5d8f92773daf988c1681fb.squirrel@www.dirwiz.net>
In-Reply-To: <20130601151053.31bcf4c0@stein>
References: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
	<20130429210536.7e006803@stein>
	<6f72ac39eb83f2835cb986629d38c646.squirrel@www.dirwiz.net>
	<641a56688770fe1d26474d9132aac52c.squirrel@www.dirwiz.net>
	<20130601151053.31bcf4c0@stein>
Date: Fri, 7 Jun 2013 20:29:00 -0400
Subject: Re: firewire_sbp2 (solved)
From: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net

On Sat, June 1, 2013 9:10 am, Stefan Richter wrote:
> On May 19 Eric Nichols (DirWiz) wrote:
>> On Tue, May 7, 2013 8:52 pm, Eric Nichols (DirWiz) wrote:
> [...]
>> > the machine is in production and I needed it to reboot.
>> > Below is a console session of a warm boot.  If I
>> > power down both the server and drobo this won't happen.
> [...]
>> > Loading, please wait...
>> > [   12.140033] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   12.212850] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   17.412049] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   17.484829] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   22.684032] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   22.756827] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   27.956049] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   28.028830] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   33.228031] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   33.300825] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > Gave up waiting for root device.  Common problems:
>> >  - Boot args (cat /proc/cmdline)
>> >    - Check rootdelay=3D (did the system wait long enough?)
>> >    - Check root=3D (did the system wait for the right device?)
>> >  - Missing modules (cat /proc/modules; ls /dev)
>> > ALERT!  /dev/disk/by-uuid/40897285-a7e5-4c33-a979-dc1e5118182c does not
>> exist.
>> >  Dropping to a shell!
>> > Rebooting automatically due to panic=3D boot argument
>> > [   38.500044] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> > [   38.572822] firewire_sbp2: fw1.0: failed to login to LUN 0000
>> >
>> >
>> > BusyBox v1.20.2 (Debian 1:1.20.0-7) built-in shell (ash)
>> > Enter 'help' for a list of built-in commands.
>> >
>> > /bin/sh: can't access tty; job control turned off
>> > (initramfs) modprobe -r firewire_sbp2
>> > (initramfs) modprobe firewire_sbp2
>> > (initramfs) [  159.520050] firewire_sbp2: fw1.0: orb reply timed out,
>> > rcode=3D0x11
>> > [  159.592831] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>> >
>> > (initramfs) exit
>> > INIT: version 2.88 booting
>> > [info] Using makefile-style concurrent boot in runlevel S.
>> > <<snip>>
>>
>> Going back through my notes I believe I've missed something.
>> workarounds=3D0x10
>> does actually work.  I just wasn't enabling it.  Once I figured this out
>> things work much better.. Here are the steps I used on my Debian system:
>>
>> Create /etc/modprobe.d/firewire_sbp2.conf
>> options firewire_sbp2 workarounds=3D0x10
>>
>> Enter the following command to add it to the boot image:
>> update-initramfs -u
>>
>> Add the following to your boot kernel options:
>> rootdelay=3D30
>>
>> rootwait won't work if you have other volumes that need to mount at boot.
>>
>> To see if the parameter was set after boot:
>> cat /sys/module/firewire_sbp2/parameters/workarounds
>
> Thanks for figuring all this out on your own and for the detailed write-up
> for the benefit of others.
>
> Normally I would ask for certain device identifiers at this point, and add
> a corresponding entry to the workarounds table in firewire-sbp2.  But in
> this case, the workaround which you found is evidently not complete:
>
> workarounds=3D0x10 alias SBP2_WORKAROUND_DELAY_INQUIRY inserts a pause af=
ter
> successful SBP-2 login/ before the first attempt of SCSI access (with the
> first SCSI request being an INQUIRY command).  But in the log which you
> posted on May 7, already the SBP-2 Login timed out.  I.e. there are
> apparently different ways in which the Drobo fails, and workarounds=3D0x10
> addresses only one of them.
>
> There is another important point to look into though:  Cold boot of PC and
> Drobo is fine while warm boot is not.  A likely cause for this may be the
> PC's initiating disk spin-down during "soft" shutdown, in one of these
> ways:
>   - Perhaps the Drobo's firmware is confused by the START STOP UNIT
>     command that the kernel sends during shutdown.
>   - Perhaps the Drobo's firmware is confused if its link layer is fully
>     powered but the attached disks are in a powered-down state (as opposed
>     to the power-on sequence of the Drobo when the firmware should be
>     prepared for having to spin up the disks and wait for them to become
>     ready).
>
> I made spin-down the default at suspend and at shutdown in Linux 2.6.27:
> http://git.kernel.org/linus/82f06e861176  (former linux1394 drivers)
> http://git.kernel.org/linus/2635f96f9086  (current firewire drivers)
>
> Some SBP-2 device firmwares need a special set of arguments in the START
> STOP UNIT command for it to function or to prevent an outright firmware
> crash:
> http://git.kernel.org/linus/3719122a520a  (former linux1394 drivers)
> http://git.kernel.org/linus/ffcaade3109c  (current firewire drivers)
>
> So, perhaps the Drobo actually needs workarounds=3D0x20 alias
> SBP2_WORKAROUND_POWER_CONDITION, or an entirely new kind of combination of
> START STOP UNIT command arguments.
>
> Or perhaps you need to let the kernel skip the START STOP UNIT altogether
> during shutdown.  You can force this by
> # echo 0 >
> /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_start_=
stop
> if the Drobo is the only FireWire disk, or by
> # for x in
> /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_start_=
stop;
> do echo 0 > $x; done
> if you have multiple FireWire disks.
>
> Note that either one of enabling SBP2_WORKAROUND_POWER_CONDITION or
> disabling manage_start_stop influences kernel behavior at shutdown (and
> at suspend), _not_ the kernel's behavior at startup.  Which means that
> you will see whether one of these works or not only by these sequences:
>
>   a) testing SBP2_WORKAROUND_POWER_CONDITION:
> 	- remove all your previous delay-based workarounds from the initrd
> 	- add firewire_sbp2 workarounds=3D0x20 to the initrd
> 	- shutdown and startup and see what happens
>
>   b) testing manage_start_stop=3D0:
> 	- remove the delay-based workarounds from the initrd
> 	- optionally remove SBP2_WORKAROUND_POWER_CONDITION from initrd
> 	  (This step is unnecessary because once manage_start_stop is off,
> 	  the kernel will not emit START STOP UNIT anymore.  There are
> 	  still ways to send START STOP UNIT from userspace, but this is
> 	  of no importance here either.)
> 	- perform the echo 0 > ... as described above
> 	- shutdown and startup and see what happens
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- ----=3D
> http://arcgraph.de/sr/
>

Hi Stefan,
Sorry for the delay.
First option: 0x20 didn't work did a cold boot, then a warm boot and got the
original results with no workarounds..

Second option: I honestly can't find the path.  The closest I got was:
/sys/bus/firewire/drivers/sbp2

My original option 0x10 does work, it's not perfect but seems stable.  I di=
d a
bit more digging and found the following (if this helps?)

/sys/bus/firewire/devices/fw1/vendor_name
Drobo

Doing a bit more digging I was able to dump the directory data of
/sys/bus/firewire/devices/fw1:

*** ./uevent
MAJOR=3D252
MINOR=3D1
DEVNAME=3Dfw1
*** ./dev
252:1
*** ./config_rom
Q	^D^D4931#M-02^@^Bb^Z^@5^F"^BIM-m^G^@M-@M-^C^@^L^P^A^@	^E^@^@M-^A^=
@^@^A^Kb^Z^@^C^F^@^@M-^A
^@^@M-Q^LM-^O^C^@^@^@^@^@^@^@^@^@ICHOGW^D^@^@^@^@^@^@^@^@^@borD^@^@^@oM-lM-=
B^S^@M-^^`^@^RM-^C^D^A^S^@M-@^@T
^@:^^^@^@=3DM-^^`^@8M-X^D^A9^A^@^@!^@^@^@;
^@:^B^@^@^W^H^@^@M-^A^@^B^A<^@^@@^T	^@^@M-^A^A^@@^T^^^@^@M-^A^B^@@^T3^@^@M-=
^A&\^C^@^@^@^@^@^@^@^@^@2veRM-V_^V^@^@^@^@^@^@^@^@^@:GFMATADBOR-CITODM;SRD:=
L;OBO:DMC;PBSSALCID:SD;KSRCSEITPID:NO
ataoboRscitorD
^@^@obM-V_^V^@^@^@^@^@^@^@^@^@:GFMATADBOR-CITODM;SRD:L;OBO:DMC;PBSSALCID:SD=
;KSRCSEITPID:NO
ataoboRscitorD
^@^@obM-V_^V^@^@^@^@^@^@^@^@^@:GFMATADBOR-CITODM;SRD:L;OBO:DMC;PBSSALCID:SD=
;KSRCSEITPID:NO
ataoboRscitorD ^@^@ob*** ./guid
0x001a620202220635
*** ./units
0x00609e:0x010483
*** ./vendor
0x001a62
*** ./vendor_name
Drobo
*** ./power/async
disabled
*** ./power/runtime_status
unsupported
*** ./power/runtime_usage
0
*** ./power/runtime_active_kids
0
*** ./power/runtime_enabled
disabled
*** ./power/control
auto
*** ./power/runtime_suspended_time
0
*** ./power/runtime_active_time
0
*** ./power/autosuspend_delay_ms
*** ./fw1.0/uevent
DRIVER=3Dsbp2
MODALIAS=3Dieee1394:ven00001A62mo00000002sp0000609Ever00010483
*** ./fw1.0/modalias
ieee1394:ven00001A62mo00000002sp0000609Ever00010483
*** ./fw1.0/rom_index
22
*** ./fw1.0/specifier_id
0x00609e
*** ./fw1.0/version
0x010483
*** ./fw1.0/model
0x000002
*** ./fw1.0/model_name
Rev2
*** ./fw1.0/power/async
disabled
*** ./fw1.0/power/runtime_status
unsupported
*** ./fw1.0/power/runtime_usage
0
*** ./fw1.0/power/runtime_active_kids
1
*** ./fw1.0/power/runtime_enabled
disabled
*** ./fw1.0/power/control
auto
*** ./fw1.0/power/runtime_suspended_time
0
*** ./fw1.0/power/runtime_active_time
0
*** ./fw1.0/power/autosuspend_delay_ms
*** ./fw1.0/host4/uevent
DEVTYPE=3Dscsi_host
*** ./fw1.0/host4/power/async
enabled
*** ./fw1.0/host4/power/runtime_status
active
*** ./fw1.0/host4/power/runtime_usage
0
*** ./fw1.0/host4/power/runtime_active_kids
1
*** ./fw1.0/host4/power/runtime_enabled
enabled
*** ./fw1.0/host4/power/control
auto
*** ./fw1.0/host4/power/runtime_suspended_time
0
*** ./fw1.0/host4/power/runtime_active_time
1362572
*** ./fw1.0/host4/power/autosuspend_delay_ms
*** ./fw1.0/host4/scsi_host/host4/uevent
*** ./fw1.0/host4/scsi_host/host4/unique_id
0
*** ./fw1.0/host4/scsi_host/host4/host_busy
0
*** ./fw1.0/host4/scsi_host/host4/cmd_per_lun
1
*** ./fw1.0/host4/scsi_host/host4/can_queue
1
*** ./fw1.0/host4/scsi_host/host4/sg_tablesize
128
*** ./fw1.0/host4/scsi_host/host4/sg_prot_tablesize
0
*** ./fw1.0/host4/scsi_host/host4/unchecked_isa_dma
0
*** ./fw1.0/host4/scsi_host/host4/proc_name
sbp2
*** ./fw1.0/host4/scsi_host/host4/scan
*** ./fw1.0/host4/scsi_host/host4/state
running
*** ./fw1.0/host4/scsi_host/host4/supported_mode
Initiator
*** ./fw1.0/host4/scsi_host/host4/active_mode
Initiator
*** ./fw1.0/host4/scsi_host/host4/prot_capabilities
0
*** ./fw1.0/host4/scsi_host/host4/prot_guard_type
0
*** ./fw1.0/host4/scsi_host/host4/host_reset
*** ./fw1.0/host4/scsi_host/host4/power/async
enabled
*** ./fw1.0/host4/scsi_host/host4/power/runtime_status
unsupported
*** ./fw1.0/host4/scsi_host/host4/power/runtime_usage
0
*** ./fw1.0/host4/scsi_host/host4/power/runtime_active_kids
0
*** ./fw1.0/host4/scsi_host/host4/power/runtime_enabled
disabled
*** ./fw1.0/host4/scsi_host/host4/power/control
auto
*** ./fw1.0/host4/scsi_host/host4/power/runtime_suspended_time
0
*** ./fw1.0/host4/scsi_host/host4/power/runtime_active_time
0
*** ./fw1.0/host4/scsi_host/host4/power/autosuspend_delay_ms
*** ./fw1.0/host4/target4:0:0/uevent
DEVTYPE=3Dscsi_target
*** ./fw1.0/host4/target4:0:0/power/async
enabled
*** ./fw1.0/host4/target4:0:0/power/runtime_status
active
*** ./fw1.0/host4/target4:0:0/power/runtime_usage
0
*** ./fw1.0/host4/target4:0:0/power/runtime_active_kids
1
*** ./fw1.0/host4/target4:0:0/power/runtime_enabled
enabled
*** ./fw1.0/host4/target4:0:0/power/control
auto
*** ./fw1.0/host4/target4:0:0/power/runtime_suspended_time
0
*** ./fw1.0/host4/target4:0:0/power/runtime_active_time
1362536
*** ./fw1.0/host4/target4:0:0/power/autosuspend_delay_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/uevent
DEVTYPE=3Dscsi_device
DRIVER=3Dsd
MODALIAS=3Dscsi:t-0x00
*** ./fw1.0/host4/target4:0:0/4:0:0:0/device_blocked
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/type
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_level
6
*** ./fw1.0/host4/target4:0:0/4:0:0:0/vendor
TRUSTED
*** ./fw1.0/host4/target4:0:0/4:0:0:0/model
Mass Storage
*** ./fw1.0/host4/target4:0:0/4:0:0:0/rev
2.00
*** ./fw1.0/host4/target4:0:0/4:0:0:0/rescan
*** ./fw1.0/host4/target4:0:0/4:0:0:0/delete
*** ./fw1.0/host4/target4:0:0/4:0:0:0/state
running
*** ./fw1.0/host4/target4:0:0/4:0:0:0/timeout
30
*** ./fw1.0/host4/target4:0:0/4:0:0:0/iocounterbits
32
*** ./fw1.0/host4/target4:0:0/4:0:0:0/iorequest_cnt
0x1611
*** ./fw1.0/host4/target4:0:0/4:0:0:0/iodone_cnt
0x1611
*** ./fw1.0/host4/target4:0:0/4:0:0:0/ioerr_cnt
0x1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/modalias
scsi:t-0x00
*** ./fw1.0/host4/target4:0:0/4:0:0:0/evt_media_change
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/async
enabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/runtime_status
active
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/runtime_usage
2
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/runtime_active_kids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/runtime_enabled
forbidden
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/control
on
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/runtime_suspended_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/runtime_active_time
1362700
*** ./fw1.0/host4/target4:0:0/4:0:0:0/power/autosuspend_delay_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/uevent
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/cache_type
write through
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/FUA
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/allow_restart
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/manage_start_stop
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/protection_type
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/protection_mode
none
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/app_tag_own
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/thin_provisioning
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/provisioning_mode
full
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/async
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/runtime_status
unsupported
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/runtime_usage
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/runtime_activ=
e_kids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/runtime_enabl=
ed
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/control
auto
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/runtime_suspended=
_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/runtime_activ=
e_time
0
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/power/autosuspend_delay=
_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/uevent
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/async
enabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/runtime_sta=
tus
unsupported
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/runtime_usa=
ge
0
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/runtime_active_=
kids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/runtime_ena=
bled
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/control
auto
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/runtime_suspend=
ed_time
0
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/runtime_active_=
time
0
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_device/4:0:0:0/power/autosuspend_del=
ay_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/uevent
MAJOR=3D21
MINOR=3D1
DEVNAME=3Dsg1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/dev
21:1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/async
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/runtime_status
unsupported
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/runtime_usage
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/runtime_active=
_kids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/runtime_enabled
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/control
auto
***
./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/runtime_suspended_=
time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/runtime_active=
_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_generic/sg1/power/autosuspend_de=
lay_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/queue_depth
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/queue_type
none
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/uevent
MAJOR=3D253
MINOR=3D1
DEVNAME=3Dbsg/4:0:0:0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/dev
253:1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/async
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/runtime_status
unsupported
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/runtime_usage
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/runtime_active_kids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/runtime_enabled
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/control
auto
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/runtime_suspended_t=
ime
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/runtime_active_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/bsg/4:0:0:0/power/autosuspend_delay_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/ieee1394_id
001a620202220635:000458:0000
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/uevent
MAJOR=3D8
MINOR=3D16
DEVNAME=3Dsdb
DEVTYPE=3Ddisk
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/dev
8:16
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/range
16
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/ext_range
256
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/removable
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/ro
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/size
4294967160
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/alignment_offset
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/discard_alignment
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/capability
50
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/stat
    4435      916   180511   283840     1163     8768    79472   796004=20=
=20=20=20=20=20=20
0   156772  1079832
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/inflight
       0        0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/async
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/runtime_status
unsupported
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/runtime_usage
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/runtime_active_kids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/runtime_enabled
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/control
auto
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/runtime_suspended_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/runtime_active_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/power/autosuspend_delay_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/uevent
MAJOR=3D8
MINOR=3D17
DEVNAME=3Dsdb1
DEVTYPE=3Dpartition
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/dev
8:17
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/partition
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/start
34
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/size
4294967093
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/ro
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/alignment_offset
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/discard_alignment
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/stat
    4409      913   180279   253124     1163     8768    79472   796004=20=
=20=20=20=20=20=20
0   126624  1049116
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/inflight
       0        0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/trace/enable
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/trace/act_mask
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/trace/pid
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/trace/start_lba
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/trace/end_lba
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/async
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/runtime_status
unsupported
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/runtime_usage
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/runtime_active_k=
ids
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/runtime_enabled
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/control
auto
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/runtime_suspende=
d_time
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/runtime_active_t=
ime
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1/power/autosuspend_dela=
y_ms
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/trace/enable
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/trace/act_mask
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/trace/pid
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/trace/start_lba
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/trace/end_lba
disabled
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/nr_requests
128
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/read_ahead_kb
128
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/max_hw_sectors_kb
512
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/max_sectors_kb
512
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/max_segments
128
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/max_integrity_segments
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/max_segment_size
65532
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/scheduler
noop deadline [cfq]
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/hw_sector_size
512
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/logical_block_size
512
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/physical_block_size
512
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/minimum_io_size
512
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/optimal_io_size
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/discard_granularity
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/discard_max_bytes
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/discard_zeroes_data
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/rotational
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/nomerges
0
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/rq_affinity
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iostats
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/add_random
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/quantum
8
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/fifo_expire_s=
ync
124
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/fifo_expire_a=
sync
248
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/back_seek_max
16384
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/back_seek_pen=
alty
2
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/slice_sync
100
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/slice_async
40
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/slice_async_rq
2
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/slice_idle
8
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/group_idle
8
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/queue/iosched/low_latency
1
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/events
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/events_async
*** ./fw1.0/host4/target4:0:0/4:0:0:0/block/sdb/events_poll_msecs
-1






