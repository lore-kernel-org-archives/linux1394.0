Message-ID: <3DBDB89E.8080800@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: writes 2 blocks when 1 requested
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 05:20:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am using Linux to test a customization I am writing to the Oxford 911 
firmware.  I found something really odd.

Trying to just do a simple test, I write one block to the first sector of the 
drive that's connected to the 911:

dd if=/dev/zero of=/dev/sdb bs=512 count=1

But my debugging indicates that two sectors are being written.  For a long time 
I thought this was a bug in my code but I think Linux is really sending two sectors.

I enabled scsi logging in the kernel.  If I do this:

echo "scsi log hlcomplete 2" > /proc/scsi/scsi

then do my dd test, then give the command "dmesg | less", it also seems to 
indicate that two sectors are beging written.

Should this be happening?

Also, would there be a simple way I could prevent the first read from the drive 
when it is detected on the bus?  It makes things a little more complicted for me 
that when I insert the modules, that some sectors always get read write away.  I 
guess it's reading the partition map.  I'm using a drive that's not partitioned 
and just scribbling zeros hither and yon, and would like to keep things as 
simple as possible.

And use I have already wiped my boot block & partition map of my boot drive once 
by giving /dev/sda instead of /dev/sdb.  Fortunately I had a backup boot sector 
and got it together to restore it before I rebooted.  After that I wrote a 
little script rather than typing in the command every time.

Mike
-- 
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.




