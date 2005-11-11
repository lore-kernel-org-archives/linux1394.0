From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: ViPower VP-9009 FireWire to IDE cable recognition error
Message-ID: <Pine.LNX.4.60.0511111941590.20665@kepler.fjfi.cvut.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 11 10:52:03 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 1394 devel <linux1394-devel@lists.sourceforge.net>

Hi,

does anybody have a practical experience with using the ViPower VP-9009 
FireWire to IDE cable under Linux? I'm only getting these messages:

[   93.412851] sbp2: $Rev: 1306 $ Ben Collins <bcollins@debian.org>
[   94.236241] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
[   94.265505] ieee1394: Error parsing configrom for node 0-00:1023
[   94.265614] ieee1394: Node changed: 0-00:1023 -> 0-01:1023
[   63.329901] ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[0010100300002a25]
[   63.330030] scsi3 : SCSI emulation for IEEE-1394 SBP-2 Devices
[   65.244051] ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
[   65.244786] sbp2: probe of 0010100300002a25-0 failed with error -16

Is it a problem of the driver or the device? ViPower doesn't seem to have 
any Firmware update on their web site and under windows it works well 
(without any additional drivers or software), so why it fails like this 
under Linux?

Martin



