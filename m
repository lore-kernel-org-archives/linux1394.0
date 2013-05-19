Message-ID: <641a56688770fe1d26474d9132aac52c.squirrel@www.dirwiz.net>
In-Reply-To: <6f72ac39eb83f2835cb986629d38c646.squirrel@www.dirwiz.net>
References: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
	<20130429210536.7e006803@stein>
	<6f72ac39eb83f2835cb986629d38c646.squirrel@www.dirwiz.net>
Date: Sun, 19 May 2013 16:16:22 -0400
Subject: Re: firewire_sbp2 (solved)
From: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, =?iso-8859-1?Q?=22Kristian_H=C3=B8gsberg=22?= <krh@bitplanet.net>

On Tue, May 7, 2013 8:52 pm, Eric Nichols (DirWiz) wrote:
> On Mon, April 29, 2013 3:05 pm, Stefan Richter wrote:
>> On Apr 29 Eric Nichols (DirWiz) wrote:
>>> I currently have a 2nd gen drobo that's been working great on
>>> Debian Squeeze 2.6.32-5-amd64.
>>>
>>> On another machine I upgraded to Wheezy 3.2.0-4-amd64.  My root file sy=
stem
>>> is
>>> on the drobo and on boot up I get a bunch of firewire timeout errors and
>>> eventually none of the luns are discovered.
>>
>> Logs would be good to have.
>>
>> Is this login timeout or reconnect timeout or SCSI command timeout?
>>
>> Do /sys/bus/firewire/devices/fw* entries get created, or are even these
>> missing after failure?  (Probably cumbersome to find out if all this
>> happens before the real root fs is available.)
>>
>> Is the kernel and initrd loaded from the Drobo too, or from elsewhere?  =
(I
>> guess from elsewhere, because your XIO2213A controller indicates that th=
is
>> is not an Apple PC.  Apple's BIOS implements an own SBP-2 initiator, whi=
ch
>> confuses some targets who first accept the login from the BIOS but then
>> reject the login from the OS.)
>>
>>> I can fix this in the
>>> initrdprompt by reloading the firewire_sbp2 module.  It seems that the
>>> module
>>> isn't waiting long enough.
>>
>> The usual cause of failures after timeout is a crashed target firmware,
>> or other malfunction of the firmware.  The target being too slow =3D=3D =
the
>> initiator not waiting long enough would be a first.
>>
>>> I have tried every workaround including 0x10 with no luck.
>>
>> Long ago I added workaround 0x10 (extra pause after successful SBP-2 log=
in/
>> before attempt of SCSI inquiry) for a Texas Instruments StorageLynx based
>> single-disk 3.5" HDD enclosure.  In later kernels that device no longer
>> needed this rather specific workaround; maybe Linux' SCSI core was chang=
ed
>> to retry inquiry more, or something like that.  For a long time now we a=
re
>> not having any known device that would use this workaround, and it is not
>> surprising that this flag did not help with your case.
>>
>>> The only added info I can give you as a clue is that it does not
>>> happen when the machine is cold booted only on warm boot.
>>
>> Is machine cold boot implying a cold boot of the Drobo as well?
>>
>>> The card I am using is:
>>> 05:00.0 PCI bridge: Texas Instruments XIO2213A/B/XIO2221 PCI Express to=
 PCI
>>> Bridge [Cheetah Express] (rev 01)
>>> 06:00.0 FireWire (IEEE 1394): Texas Instruments XIO2213A/B/XIO2221
>>> IEEE-1394b
>>> OHCI Controller [Cheetah Express] (rev 01)
>>
>> This controller works very well for SBP-2 in my experience, except if it
>> has to deal with devices or hubs which contain the Texas Instruments
>> TSB81BA3(A/B/C) phy.  If you are curious enough what phy chip is in the
>> Drobo but can't open it up to look, there is a tool called lsfirewirephy
>> which lists all phys on the bus:  http://code.google.com/p/jujuutils/
>>
>>> The 2nd Gen Drobo is running the latest firmware.
>>>
>>> Right now I have a workaround for making this work but was wandering if=
 you
>>> had any ideas that might help.
>>
>> Personally I haven't dealt with Drobos yet, and I don't remember
>> particular reports about it.
>> --
>> Stefan Richter
>> -=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D-- =3D=3D=3D-=3D
>> http://arcgraph.de/sr/
>>
>
> Thanks for the response.  Sorry for the delay but the machine is in produ=
ction
> and I needed it to reboot.  Below is a console session of a warm boot.  I=
f I
> power down both the server and drobo this won't happen.  I agree with your
> assessment that this is a timing issue.  Hope this helps..
>
> <<snip>>
> Loading, please wait...
> [   12.140033] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   12.212850] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   17.412049] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   17.484829] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   22.684032] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   22.756827] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   27.956049] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   28.028830] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   33.228031] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   33.300825] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> Gave up waiting for root device.  Common problems:
>  - Boot args (cat /proc/cmdline)
>    - Check rootdelay=3D (did the system wait long enough?)
>    - Check root=3D (did the system wait for the right device?)
>  - Missing modules (cat /proc/modules; ls /dev)
> ALERT!  /dev/disk/by-uuid/40897285-a7e5-4c33-a979-dc1e5118182c does not e=
xist.
>  Dropping to a shell!
> Rebooting automatically due to panic=3D boot argument
> [   38.500044] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
> [   38.572822] firewire_sbp2: fw1.0: failed to login to LUN 0000
>
>
> BusyBox v1.20.2 (Debian 1:1.20.0-7) built-in shell (ash)
> Enter 'help' for a list of built-in commands.
>
> /bin/sh: can't access tty; job control turned off
> (initramfs) modprobe -r firewire_sbp2
> (initramfs) modprobe firewire_sbp2
> (initramfs) [  159.520050] firewire_sbp2: fw1.0: orb reply timed out,
> rcode=3D0x11
> [  159.592831] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
>
> (initramfs) exit
> INIT: version 2.88 booting
> [info] Using makefile-style concurrent boot in runlevel S.
> <<snip>>
>
>

Going back through my notes I believe I've missed something.  workarounds=
=3D0x10
does actually work.  I just wasn't enabling it.  Once I figured this out
things work much better.. Here are the steps I used on my Debian system:

Create /etc/modprobe.d/firewire_sbp2.conf
options firewire_sbp2 workarounds=3D0x10

Enter the following command to add it to the boot image:
update-initramfs -u

Add the following to your boot kernel options:
rootdelay=3D30

rootwait won't work if you have other volumes that need to mount at boot.

To see if the parameter was set after boot:
cat /sys/module/firewire_sbp2/parameters/workarounds






