Message-ID: <4790B4BB.3070407@s5r6.in-berlin.de>
Date: Fri, 18 Jan 2008 15:16:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Implementing a SBP2 device on Linux
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<4790A1A3.3060900@s5r6.in-berlin.de>	<4790A441.7050401@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
In-Reply-To: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Bowen <jbowen@BlackbirdTech.com>
Cc: linux1394-devel@lists.sourceforge.net

John Bowen wrote:
> The Windows XP box (initiator) sees the SBP2 device, but
> won't start the driver for it.  In device manager, it shows "UNKNOWN
> VENDOR AND MODEL IEEE 1394 SBP2 Device" under "Disk Drives".  The device
> status shows "This device cannot start. (Code 10)".  This is preventing
> Disk Administrator from seeing the drive, so I can't partition it.

At the moment, all I can say "it worked for me" with an XP pro SP2
initiator.  I don't remember how I partitioned and formatted the
Endpoint disk when I tested that.  Could have been any of Linux, OS X,
or XP.  Or maybe I actually took an image of an actual HDD which was
accessible to XP beforehand.  Still, it's curious that you can't
initialize the unpartitioned Endpoint disk.
-- 
Stefan Richter
-=====-==--- ---= =--=-
http://arcgraph.de/sr/



