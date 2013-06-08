Date: Sat, 8 Jun 2013 12:05:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_sbp2 (solved)
Message-ID: <20130608120507.7139c724@stein>
In-Reply-To: <dab533214e5d8f92773daf988c1681fb.squirrel@www.dirwiz.net>
References: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
	<20130429210536.7e006803@stein>
	<6f72ac39eb83f2835cb986629d38c646.squirrel@www.dirwiz.net>
	<641a56688770fe1d26474d9132aac52c.squirrel@www.dirwiz.net>
	<20130601151053.31bcf4c0@stein>
	<dab533214e5d8f92773daf988c1681fb.squirrel@www.dirwiz.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net

On Jun 07 Eric Nichols (DirWiz) wrote:
> On Sat, June 1, 2013 9:10 am, Stefan Richter wrote:
> > Or perhaps you need to let the kernel skip the START STOP UNIT altogether
> > during shutdown.  You can force this by
> > # echo 0 >
> > /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_start_stop
> > if the Drobo is the only FireWire disk, or by
> > # for x in
> > /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_start_stop;
> > do echo 0 > $x; done
> > if you have multiple FireWire disks.
[...]
> First option: 0x20 didn't work did a cold boot, then a warm boot and got
> the original results with no workarounds..
> 
> Second option: I honestly can't find the path.  The closest I got was:
> /sys/bus/firewire/drivers/sbp2

Oh, sorry, the name of firewire-sbp2 which appears under
/sys/bus/firewire/drivers/ has been changed in the meantime.  (This
happened in kernel 3.4 in the context of some kernel log related
changes.)  The rest of the path should still be the same; let's see below.

> My original option 0x10 does work, it's not perfect but seems stable.  I did a
> bit more digging and found the following (if this helps?)
> 
> /sys/bus/firewire/devices/fw1/vendor_name
> Drobo
> 
> Doing a bit more digging I was able to dump the directory data of
> /sys/bus/firewire/devices/fw1:
> 
> *** ./uevent
> MAJOR=252
> MINOR=1
> DEVNAME=fw1
> *** ./dev
> 252:1
> *** ./config_rom
> Q	^D^D4931#M-02^@^Bb^Z^@5^F"^BIM-m^G^@M-@M-^C^@^L^P^A^@	^E^@^@M-^A^@^@^A^Kb^Z^@^C^F^@^@M-^A

This is a binary file; could you send this as file attachment?  Or better
yet, you could produce an annotated hex-dump from it with a python script
called "crpp" from https://user.in-berlin.de/~s5r6/linux1394/utils/ (i.e.
"crpp < /sys/bus/firewire/devices/fw1/config_rom") and post this output.

[...]
> *** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/manage_start_stop
> 1

There it is.  If this is switched to 0, then the sd driver will not
generate a START STOP UNIT (with parameters to put the device into stopped
state) at the next shutdown.  Hence,
# echo 0 > /sys/bus/firewire/drivers/sbp2/*/*/*/*/scsi_disk/*/manage_start_stop
(The leftmost asterisk would resolve to fw1.0 if there is only one
FireWire controller and only one FireWire disk.  The other asterisks
resolve to different names from session to session, depending on the
number of present SCSI and SATA devices and order of their discovery.)
-- 
Stefan Richter
-=====-===-= -==- -=---
http://arcgraph.de/sr/



