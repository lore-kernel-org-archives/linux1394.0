From: Erik Johansson <erik@filmlight.ltd.uk>
Subject: M5253 chipset
Message-ID: <Pine.LNX.4.44.0501031139430.29370-100000@columbia.filmlight.ltd.uk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  3 04:36:05 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello!

I have a Belkin "USB 2.0 + Firewire PCI Card" with the M5253 chipset that 
I would like to use with a LaCie Big Disk 500. 

I use kernel 2.6.8.1 and driver versions as below
ohci1394: $Rev: 1223
sbp2: $Rev: 1219

I get the following messages when pluggin in my disk:
11:22:55 io kernel: ieee1394: Error parsing configrom for node 0-01:1023
11:22:55 io kernel: ieee1394: Error parsing configrom for node 0-00:1023
11:23:06 io ieee1394.agent[2693]: ... no drivers for IEEE1394 product 0x/0x/0x
11:23:06 io ieee1394.agent[2707]: ... no drivers for IEEE1394 product 0x/0x/0x
11:23:06 io kernel: sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
11:23:06 io kernel: scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
11:23:27 io kernel: ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
11:23:27 io kernel: sbp2: probe of 00d04b440b03bb7a-0 failed with error -16

I also tried it with the force_inquiry_hack=1 parameter to sbp2, which 
didn't work but gave the following additional message
12:26:48 io kernel: ieee1394: sbp2: sbp2_firmware_revision = 106

Unfortunately I am stuck with this card/chipset. Is there any known hack 
that I can apply to make it work? Any other help/advise would also be 
appreciated!

Keep up the good work!
Cheers!
--> Erik




