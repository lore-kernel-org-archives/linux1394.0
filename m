Message-Id: <200408260727.i7Q7RCFV011657@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: sbp2/scsi may not survive bus topology changes
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 26 00:28:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Sbp2 under 2.6 always had more difficulties with 1394 bus resets
and topology changes than under 2.4. Earlier drivers often failed
to reconnect. Bus resets during data transfer almost always
result in damaging scsi IO errors (also with current drivers
IIRC).

Yesterday I observed another type of misbehaviour: I had 2 CD-ROM
and 1 HDD connected over SBP2. I quit all processes that accessed
the HDD but did not umount its partition. Then I switched one
CD-ROM off. When I then started new processes that accessed the
partition over SBP2, they hung immediately. The strangest thing
is, there was not a single message from any kernel component in
the syslog during the whole situation. When I shut the system
down after that, messages like '/mnt/point is not mounted'
appeared on the console shortly before shutdown. The shutdown
scripts did not cause any kernel messages either.

This is kernel 2.6.8.1 + ieee1394-1233 (and it's not quite like
what I am used to from kernel 2.4...) Maybe I look into this
further when time permits.
-- 
Stefan Richter
-=====-=-=-- =--- ==-=-
http://arcgraph.de/sr/




