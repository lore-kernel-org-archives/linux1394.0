Message-Id: <200401262311.i0QNBWJP031287@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: sbp2 device management(?) messed up in trunk
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 26 15:21:19 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is kernel 2.6.1 (a mandrake contrib kernel because I'm too
lazy to patch the one 3rd party filesystem I like to have by
myself) and the ieee1394 trunk 1108:

As I may have mentioned earlier, sbp2 has grave difficulties to
reconnect to some bridges after a bus reset. The kind of bridge
matters how probable the reconnect failure is, but the particlar
reason for a bus reset does not. The funny thing is, a more
conformant Oxsemi 911 bridge cannot be reconnected to in 99.9%
whereas a less conformant TI based bridge can be reconnected to 
practically all of the time. An older LSI based bridge seems also
to be unaffected from the problem.

This is a 2.6 only problem. And some posts to linux1394-user let
me believe it is a common problem with 2.6.

Today I also noticed that sbp2 logs "reconnect timed-out" for a
node that has been disconnected from the bus circa 1 second ago.
Another 10 seconds after that, "login timed-out" is logged for
this non-existent node. Compare that with kernel 2.4 where sbp2
used to log "Logged out of SBP-2 device" promptly after physical
disconnection (somewhat misleading btw.; it does not log out
actually). But under kernel 2.6, the "Logged out" message only 
appears during unloading of the sbp2 module but never after
device disconnection.

Therefore I wonder if the whole reconnection problem of the
trunk's sbp2 is not a subtle timing issue but rather a basic
problem with device management in sbp2. (Or/and with the mid
level, i.e. nodemgr, or in conjunction with the Linux Driver
Model? When an SBP-2 device was disconnected, the symlink of the
device under ...sys/bus/ieee1394/drivers/sbp2/ is removed only
after these 10+ seconds and the "login timed-out".)

Platform is i586 uniprocessor, gcc 3.3.1, VIA OHCI.
Kernel preemption has no effect on the problem.
-- 
Stefan Richter
-=====-=-=-- ---= ==-==
http://arcgraph.de/sr/




