Message-ID: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
Date: Mon, 29 Apr 2013 11:03:04 -0400
Subject: firewire_sbp2
From: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?=22Kristian_H=F8gsberg=22?= <krh@bitplanet.net>

Many thanks to Kristian for pointing me in the right place to send in this
report.

I currently have a 2nd gen drobo that's been working great on
Debian Squeeze 2.6.32-5-amd64.

On another machine I upgraded to Wheezy 3.2.0-4-amd64.  My root file system=
 is
on the drobo and on boot up I get a bunch of firewire timeout errors and
eventually none of the luns are discovered.  I can fix this in the
initrdprompt by reloading the firewire_sbp2 module.  It seems that the modu=
le
isn't waiting long enough.  I have  tried every workaround including 0x10 w=
ith
no luck.  The only added info I can give you as a clue is that it does not
happen when the machine is cold booted only on warm boot.

The card I am using is:
05:00.0 PCI bridge: Texas Instruments XIO2213A/B/XIO2221 PCI Express to PCI
Bridge [Cheetah Express] (rev 01)
06:00.0 FireWire (IEEE 1394): Texas Instruments XIO2213A/B/XIO2221 IEEE-139=
4b
OHCI Controller [Cheetah Express] (rev 01)

The 2nd Gen Drobo is running the latest firmware.

Right now I have a workaround for making this work but was wandering if you
had any ideas that might help.
Thanks
Eric




