From: iowa@gmx.net
Subject: multiple LUN support?
Message-ID: <20030309200047.A949@telecoma.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  9 19:57:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

hello,

i have problems getting the second harddrive recognized
under the following setup:

1 x external firewire enclosure (Oxford 911)
2 x seagate barracuda V 120gb harddrives
redhat rawhide 2.4.20-2.9
ohci1394: $Rev: 693 $
TSB12LV26 ohci pci firewire card

i can access the first(?) harddrive without any problems
and both show up under windows xp, where i get the harddrives
recognized as:

Oxford 911G IEEE 1394 SBP2 Device at LUN 0
Unknown Vendor and Model IEEE 1394 SBP2 Device at LUN 1

it was pointed out to me on linux1394-user that multiple
LUNs per device might not be supported in the 2.4 1394
branch.

i found an older thread about this topic, but it is 
unclear if that code made it into the main branch.

http://www.geocrawler.com/mail/thread.php3?subject=sbp2+multi-LUN+for+DVD+jukebox&list=2711

any other pointers about multiple LUNs support?

cheers,
-iowa




