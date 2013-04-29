Date: Mon, 29 Apr 2013 21:05:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_sbp2
Message-ID: <20130429210536.7e006803@stein>
In-Reply-To: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
References: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
Cc: Kristian =?UTF-8?B?SMO4Z3Ni?= =?UTF-8?B?ZXJn?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On Apr 29 Eric Nichols (DirWiz) wrote:
> I currently have a 2nd gen drobo that's been working great on
> Debian Squeeze 2.6.32-5-amd64.
> 
> On another machine I upgraded to Wheezy 3.2.0-4-amd64.  My root file system is
> on the drobo and on boot up I get a bunch of firewire timeout errors and
> eventually none of the luns are discovered.

Logs would be good to have.

Is this login timeout or reconnect timeout or SCSI command timeout?

Do /sys/bus/firewire/devices/fw* entries get created, or are even these
missing after failure?  (Probably cumbersome to find out if all this
happens before the real root fs is available.)

Is the kernel and initrd loaded from the Drobo too, or from elsewhere?  (I
guess from elsewhere, because your XIO2213A controller indicates that this
is not an Apple PC.  Apple's BIOS implements an own SBP-2 initiator, which
confuses some targets who first accept the login from the BIOS but then
reject the login from the OS.)

> I can fix this in the
> initrdprompt by reloading the firewire_sbp2 module.  It seems that the module
> isn't waiting long enough.

The usual cause of failures after timeout is a crashed target firmware,
or other malfunction of the firmware.  The target being too slow == the
initiator not waiting long enough would be a first.

> I have tried every workaround including 0x10 with no luck.

Long ago I added workaround 0x10 (extra pause after successful SBP-2 login/
before attempt of SCSI inquiry) for a Texas Instruments StorageLynx based
single-disk 3.5" HDD enclosure.  In later kernels that device no longer
needed this rather specific workaround; maybe Linux' SCSI core was changed
to retry inquiry more, or something like that.  For a long time now we are
not having any known device that would use this workaround, and it is not
surprising that this flag did not help with your case.

> The only added info I can give you as a clue is that it does not
> happen when the machine is cold booted only on warm boot.

Is machine cold boot implying a cold boot of the Drobo as well?

> The card I am using is:
> 05:00.0 PCI bridge: Texas Instruments XIO2213A/B/XIO2221 PCI Express to PCI
> Bridge [Cheetah Express] (rev 01)
> 06:00.0 FireWire (IEEE 1394): Texas Instruments XIO2213A/B/XIO2221 IEEE-1394b
> OHCI Controller [Cheetah Express] (rev 01)

This controller works very well for SBP-2 in my experience, except if it
has to deal with devices or hubs which contain the Texas Instruments
TSB81BA3(A/B/C) phy.  If you are curious enough what phy chip is in the
Drobo but can't open it up to look, there is a tool called lsfirewirephy
which lists all phys on the bus:  http://code.google.com/p/jujuutils/

> The 2nd Gen Drobo is running the latest firmware.
> 
> Right now I have a workaround for making this work but was wandering if you
> had any ideas that might help.

Personally I haven't dealt with Drobos yet, and I don't remember
particular reports about it.
-- 
Stefan Richter
-=====-===-= -=-- ===-=
http://arcgraph.de/sr/



