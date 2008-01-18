Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: Implementing a SBP2 device on Linux
Date: Fri, 18 Jan 2008 08:38:14 -0500
Message-ID: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
In-Reply-To: <4790A441.7050401@s5r6.in-berlin.de>
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<4790A1A3.3060900@s5r6.in-berlin.de>
	<4790A441.7050401@s5r6.in-berlin.de>
From: "John Bowen" <jbowen@BlackbirdTech.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

Stefan,

Thanks for the clarification.  It's confusing based on which end of the
line you are looking from at any point in time.  I'll try to be more
careful with my nomenclature.

I was able to get endpoint to execute, but the disk device is not being
properly exposed to a Windows XP box that's connected to it.

I created a 256M flat file of all zeros that I'm using in the
endpoint.conf.  The Windows XP box (initiator) sees the SBP2 device, but
won't start the driver for it.  In device manager, it shows "UNKNOWN
VENDOR AND MODEL IEEE 1394 SBP2 Device" under "Disk Drives".  The device
status shows "This device cannot start. (Code 10)".  This is preventing
Disk Administrator from seeing the drive, so I can't partition it.

However, I plugged the target into a Linux-based initiator with raw1394
and sbp2 on it and gparted successfully found the new device and allowed
me to partition and format the target without any hassle.  After
creating the partition (whole disk) and formatting it, I plugged the
target back into the XP based initiator and it's still the same problem.
It doesn't seem to like the vendor and model in the configuration rom.



