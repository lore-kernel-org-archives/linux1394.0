From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Hanging on 2.4.21-pre7 ?
Message-ID: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 15:36:05 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I was wondering if anyone has tried to use multiple cameras with
multiple OHCI cards on kernel 2.4.21-pre7 successfully?

I'm using 8 cameras on 4 OHCI cards (2 cameras per card) and
streaming 640x480xMono image data from them simultaneously using the DMA
interface.

The firewire controllers we are using are all identical and are the Texas
Instruments TSB12LV26 IEEE-1394 Controller.

It seemed to work fine on kernel 2.4.19, however the PC we were using
couldn't handle the 8 camera image processing speed requirements we have.
So we upgraded to a new PC with an Asus A7N8X motherboard with an nVidia
nForce II chipset.  The PC has 1GB of memory and is an AMD 2700+ cpu.
Unfortunately in order to use this motherboard we needed to upgrade to a
newer kernel.... so we tried 2.4.20 and now 2.4.21-pre7 with the same
results......

------------------
Now, the Problem:
------------------

Ever since we upgraded to the new PC, my camera capture program will hang
while streaming data.  It happens sporadically.  And if I attempt to
'kill' the process when this happens, the entire machine hangs and needs
to be rebooted.

I tried limiting the memory to 512MB and 256MB with the same results.  A
memory test showed that the RAM is okay.  It looks like the ieee1394
module gets caught in a loop somewhere.

Any ideas?

Thanks,

-- Andrew



