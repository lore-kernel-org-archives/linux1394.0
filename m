Message-ID: <3DCE2A6E.9050907@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: Turning of buffer cache for a drive?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 10 01:42:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am using Linux' 1394 implementation to test some custom software I am writing 
that operates a firewire hard drive.

I have the feeling that the operating system's buffer cache is giving me 
spurious results in my tests.  I'm not entirely sure about that.  But what I 
notice is that if I write something to the drive, and read it back, I get back 
what I wrote, but if I reboot and read again, I don't get what I meant to put 
there.  This makes me think the cache is supplying my apparently correct 
results, but after rebooting and reading what's really on the drive, I see the 
results of my apparently buggy software :-/

Is there a way I can disable the kernel's buffer cache for a particular drive?

I don't have filesystems mounted on this.  The drive isn't even partitioned. 
I'm testing by using dd to copy either /dev/zero or a big text file out to 
/dev/sdb (the device for the entire drive, not a partition) - I have one 
regular SCSI disk, my firewire drive shows up as the second scsi disk.

If my drive isn't being cached, can you suggest any other reason I could be 
seeing this?

There's no doubt in my mind that my software is buggy.  What's bugging me 
though is that my tests don't seem consistent.  That's making it hard to fix my 
bug.

Thanks,

Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.






