From: "sean darcy" <seandarcy@hotmail.com>
Subject: Re: Can't get dv1394 to work on 2.6
Mime-Version: 1.0
Message-ID: <BAY9-F9hdtT8esYrJeu000120d8@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 11 07:05:08 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org


Thanks for the quick response. It was very helpful, but...

>From: Dan Dennedy <dan@dennedy.org>
>To: sean darcy <seandarcy@hotmail.com>
.....................
>You can tell
>dvgrab the device file name by supplying an argument: --dv1394
>/dev/dv1394.
>
OK, did that:

dvgrab --dv1394 /dev/dv1394 --autosplit --frames 8000  jan2004

but now it does this  ( on 2.4.22 )

Capture Started
"": buffer underrun near: timecode 45:85:85.45 date 2065.25.45 45:85:85
This error means that the frames could not be written fast enough.
"": buffer underrun near: timecode 45:85:85.45 date 2065.25.45 45:85:85
This error means that the frames could not be written fast enough.
..............

which is weird. This an amd3000 machine, 512m ram, and udma5 disks. 
Following an earlier post, I even reformatted a 32g partition from ext3 to 
ext2. Here's top output while dvgrab was running:

top - 19:49:23 up 16 min,  7 users,  load average: 0.31, 0.11, 0.05
Tasks:  77 total,   1 running,  76 sleeping,   0 stopped,   0 zombie
Cpu(s):   2.7% user,   4.7% system,   0.0% nice,  92.7% idle
Mem:    514620k total,   210764k used,   303856k free,    15856k buffers
Swap:  1534196k total,        0k used,  1534196k free,    77280k cached

But even weirder:  there was no output.  That is, no files jan2004xxx.avi. 
Indeed no files at all. The tape is 35 minutes long. dvgrab ran about 15. I 
hit ^c and got:

This error means that the frames could not be written fast enough.
"": buffer underrun near: timecode 45:85:85.45 date 2065.25.45 45:85:85
This error means that the frames could not be written fast enough.
"":     0.00 MB 0 frames timecode 45:85:85.45 date 2065.25.45 45:85:85
Capture Stopped
Warning: 108 dropped frames.

So while it dropped a bunch of frames, it seemed to be capturing something.

Also ^c did not actually kill dvgrab. I had to find the process with ps and 
kill it.




>Finally, to prevent the next set of problems for you. Please make sure
>you are using the latest release of libdv: http://sf.net/projects/libdv.
>It contains an updated kernel header for the dv1394 module to let
>applications work on 2.6.
>
I'm using:
libdv-0.101
libraw1394-0.10.0

Any help appreciated.

sean

_________________________________________________________________
Get some great ideas here for your sweetheart on Valentine's Day - and 
beyond. http://special.msn.com/network/celebrateromance.armx




