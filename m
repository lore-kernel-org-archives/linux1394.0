From: Robert Brockway <robert@timetraveller.org>
Subject: Bug report: 2.4.21 kernel
Message-ID: <Pine.LNX.4.53.0306172328090.16946@blake.timetraveller.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 20:44:07 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all.  I looked at the list archives but saw no report of this...

I have a IDE drive in an external casing which has an IDE<->Firewire
bridge.

I load the following modules before being able to use the device:

ieee1394
ohci1394
sbp2

The first two are loaded in /etc/modules and I load sbp2 just before I
want to use the device (once it is connected).  I've needed to do it this
way in order to get the device recognised.

Anyway, everything has worked perfectly with 2.4.20 (and earlier kernels
that I've used).  I booted into 2.4.21, connected the external drive and
loaded the sbp2 module.  Normally this all happens in a script but for
testing it is done on the command line here.

Here is what I saw after I loaded the sbp2 module (which loaded without
errors).

>From dmesg:

ieee1394: Node 00:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node 00:1023 changed to 01:1023
ieee1394: Device added: Node[00:1023]  GUID[0001d2000003a746]  [Oxford
Semiconductor Ltd.   ]
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]

For reference, partial lsmod output:

zen:~# lsmod
Module                  Size  Used by    Not tainted
sbp2                   15628   0  (unused)
ohci1394               22760   0  (unused)
ieee1394               40868   0  [sbp2 ohci1394]

I tried to mount the filesystem as I normally would:

zen:~# mount -t ext3 /dev/sda1 /backup2
mount: /dev/sda1 is not a valid block device

I immediately booted back into 2.4.20 and repeated the exercise.  In
2.4.20 the kernel happily recognises the device and I am able to mount and
use the filesystem as normal.

2.4.21 was made with the .config from 2.4.20.  All options are the same
except where make oldconfig prompted for new options.  Everything else in
2.4.21 seems rock solid.

I'm happy to provide any more information or conduct tests, etc.

Cheers,
	Rob

-- 
Robert Brockway B.Sc. email: robert@timetraveller.org  ICQ: 104781119
Linux counter project ID #16440 (http://counter.li.org)
"The earth is but one country and mankind its citizens" -Baha'u'llah



