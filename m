Message-ID: <3E7352DD.30804@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: Re: 1394b support coming
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 15 10:22:17 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have an Oxford 922 demo board and development kit.  I'm able to get this 
because my client sells products based on the Oxford chips.  So I could test 
your driver interacting with the 922, and if there are problems I could see 
what the 922 firmware complains about.

I also have a 911 demo board that I've been working with since last fall.  I've 
been meaning for some time to use it to look into the problems that people 
sometimes have with 911-based had drives.

Unfortunately life's been kind of hectic so I haven't been able to do much.

I'm concerned about what I could use for a protocol sniffer for 1394b.  For 400 
MB/sec I use Apple's FireBug.  It's free-as-in-beer, you just need a Mac 
running classic Mac OS that has a PCILynx chip in it.  But unless TI plans to 
make a 1394b PCILynx chip, then an inexpensive sniffer won't be possible.

To some extent I could work out problems by just running at the lower speed, 
but if I have a problem that occurs at 800 Mb that doesn't happen at 400 it 
will be hard to debug.

Mike
-- 
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.




