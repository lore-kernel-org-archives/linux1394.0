Message-ID: <3DD4FF97.25350F23@caldera.fr>
From: Thierry Pierron <thierry@caldera.fr>
MIME-Version: 1.0
Subject: Problem managing a SBP2 device
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 06:08:21 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Hi,

I have a little problem with one SBP2-compliant device. Actually, the SBP2 linux kernel
module has been designed to manage SBP2 devices that understand SCSI as upper command set.

That's my problem: my device doesn't understand SCSI, but another protocol, completly
different from SCSI. Therefore SBP2 kernel module cannot handle it directly, but it
still perform a login request (which succeeds, since it's a SBP2 command), and thus takes
exclusive control of this device (worst of all, the device doesn't support SBP2 "shared"
logins, i.e sbp2_exclusive_login doesn't work).

Patch SBP2 module isn't a good solution because :
1. It's absolutly not the right place to put specific-device ORBs into a generic driver.
2. It's too complicated, not portable on other OS, moreover linux driver stack doesn't
   (want to) support such esoteric architecture for just some weird-designed devices.

Here's the question:
Is there a way to disable SBP2 to take control of a specific device ? IIRC, SBP2 driver
performed a SCSI INQUIRY command (I don't know if it's still the case), but if yes, why
not just disconnect from device if the command fails (timeout) ?

Of course, I can unload SBP2 module, but that is not really a conveniant solution.

Thank for your help,

Thierry Pierron



