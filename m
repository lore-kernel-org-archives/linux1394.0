Message-ID: <4257C68E.7010908@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: 1394 hang on SiS chipset
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  9 05:12:46 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello List,

I have a P4 system with a SiS chipset ( Saintsong Latte P4 ).

This system has only 4 pin firewire ports so external devices need 
external power. Connected to this system is a DFG/1394 ( firewire video 
capture device ).

In a certain case, firewire devices are inaccessible on this system. 
After a try to access the firewire bus with eg. gscanbus, I only see one 
entry in the kernel logs:

"Running dma failed because Node ID is not valid"

This happens only, when I perform the following actions:

1.) Power up the system
2.) Connect the device to the system and power it externally.
3.) Power down the system and remove the power cable and keep the 
external device powered
4.) wait at least 10 seconds
5.) Replug power cable and power up system

After that, the devices are not accessible. 'gscanbus' hangs forever if 
it is started in this situation and can not be killed. The devices stay 
inaccessible no matter if I reboot or power down the system and start it 
again. But when I remove the firewire cable and replug it, firewire 
works as normal!

Since this system is used in an unmaintained Kiosk system, it is 
important to power up reliably.

I tried to unload/reload the modules and also to generate bus-resets 
with libraw1394 but no success.

Has anybody an idea what else I can do to get the firewire running 
without any user interaction?


Thanks,

  /Arne



