From: Eric Johanson <1394dev@cubesearch.com>
Subject: Second LUN probe? 
Message-ID: <Pine.LNX.4.33L2.0304010128410.24404-100000@butch.cubesearch.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  1 01:44:20 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi there,

I'm using an IOItech 142AV 1394 bridgeboard. It supports cdroms & drives.
I have two devices connected on one IDE channel:

a 48 burner
a maxtor 60 gig drive

Windows/mac OSX can see everything just fine, and can burn isos at 48x
using the internal drive (on the same IDE bus!) as the source.

However, under linux, only the primary drive (set via jumper) can be seen.

I've tried:
scsi add-single-device 0 0 0 1
and
scsi add-single-device 0 0 1 0

with no luck.  :(

I'm running 2.4.20-gentoo-r2, with the latest hotplug code.

dmesg shows:

ieee1394: Host added: Node[00:1023]  GUID[424fc0000a47a421]  [Linux
OHCI-1394]
usb-uhci.c: $Revision: 1.275 $ time 18:57:13 Mar 27 2003
usb-uhci.c: High bandwidth mode enabled
usb-uhci.c: v1.275:USB Universal Host Controller Interface driver
ieee1394: Device added: Node[01:1023]  GUID[00027a075e002c07]  [Oxford
Semiconductor Ltd.   ]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [2048]
scsi0 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
$Rev: 584 $ James Goodwin <jamesg@filanet.com>
SBP-2 module load options:
- Max speed supported: S400
- Max sectors per I/O supported: 255
- Max outstanding commands supported: 8
- Max outstanding commands per lun supported: 1
- Serialized I/O (debug): no
- Exclusive login: yes
  Vendor: CDWRITER  Model: IDE4816           Rev: 482E
  Type:   CD-ROM                             ANSI SCSI revision: 02
Attached scsi CD-ROM sr0 at scsi0, channel 0, id 0, lun 0
sr0: scsi3-mmc drive: 48x/48x writer cd/rw xa/form2 cdda tray
sr0: mmc-3 profile capable, current profile: 0h
sr0: mmc-3 profile: 0h
sr0: mmc-3 profile: 0h
scsi singledevice 0 0 0 0
scsi singledevice 0 0 0 1
scsi singledevice 0 0 1 0

So, I'm guessing that the SBP2 driver doesn't really probe the second LUN.

Looking in the code, I found the following comment:

/*
 * 02/18/02
 * Minor change to use lun when logging into sbp2 devices. First step in
supporting multi-lun devices such as CD/DVD changer devices.
*/

Running this:
./rescan-scsi-bus.sh -l -w -c -r

results in lots of messages to my logs, but no new devices. :(

swapping the primary & secondary devices results in the drive being seen,
but not the burner.  This leads me to think that the second ide (lun, I
guess?) is not been scanned.

Any ideas?

Thanks in advance,
Eric Johanson







