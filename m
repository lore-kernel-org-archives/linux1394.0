Message-Id: <200403020049.i220nM0f006362@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
In-Reply-To: <1078186424.2088.21.camel@tarm.stanford.edu>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 17:03:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: casebolt@stanford.edu
Cc: linux1394-devel@lists.sourceforge.net

On  1 Mar, Tarmigan Casebolt wrote:
> Thanks, the patch worked and I can now mount the ipod as an hfsplus
> partition as `mount -t hfsplus /dev/sdb /mnt/ipod`  Note this was not
> sdb[1,2,3] that showed up in dmesg.  Anyway that part worked very well.

Good to hear that. You could try raw read operation without hfs+
in the way by "dd count=100k < /dev/sdb > /tmp/test" or similar.
That should assure that the forced payload of 2048 is actually
acceptable. If you do that in two sessions into two testfiles you
could even verify the two results with diff.

> Trying to "eject" the ipod didn't work as well.  After umount  I did
> `rmmod ohci1394` `rmmod sbp2` `rmmod ieee1394` `rmmod hfsplus` though I
> probably should have done the hfsplus stuff first.

"umount /mnt/ipod" --- After that the ipod can practically be
unplugged. Run also a "modprobe -r sbp2" after umount and before
unplugging to be really on the safe side. There is no dependency
upon hfsplus or vice versa. There is not even a dependency of
sbp2 on ohci1394... at least not in theory. Obviously the scsi
layer did not tolerate that sdb was inaccessible since you
removed ohci1394. But the question is where that IO came from
after umount.
-- 
Stefan Richter
-=====-=-=-- --== ---=-
http://arcgraph.de/sr/




