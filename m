Message-ID: <45F3F5F9.9060402@s5r6.in-berlin.de>
Date: Sun, 11 Mar 2007 13:28:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Submit liSight driver for mainline? (iSight audio ALSA driver)
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrea Guzzo <xant@xant.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi Andrea,

would you agree if I prepare + propose liSight [1] for submission to
mainline?

There may be some drastic changes to Linux' IEEE 1394 subsystem this
year as Kristian's drivers might perhaps replace mainline's drivers.
And if this won't happen, ieee1394 core and ohci1394 are bound to
receive a lot of cleanups and some fixes which quite certainly will
affect ieee1394's and ohci1394's APIs.  There will also be general
kernel API changes which will affect liSight in a not too distant
future.  In particular, struct class_device will be removed or replaced.

You and your driver's users will have an easier time with those changes
if liSight is in Linus' tree.  Also, a submission would increase the
chance that hackers lend a hand in addressing liSight's unfinished
items.  (Quoting your TODO file:
- handle node suspend and resume
- handle bus resets
- handle host suspend and resume
- mixer component to let user control volume and gain)

BTW, how dependent on ohci1394 is your driver?  At a quick glance, it
appears it does not use ohci1394's APIs.

Also, do you know to what extent iSight's audio subunit is different
from AV/C audio units?

If you agree to a submission, please say if your contact should appear
in the MAINTAINERS file in the root directory of Linux' sources.

Speaking of a potential replacement of mainline's IEEE 1394 subsystem by
Kristian's Juju stack --- I wouldn't make such a replacement directly
dependent on a previous port of liSight to Juju, even if liSight made it
into Linus' tree before Kristian's drivers.  This is unlike eth1394
which I'd like to port/ to have ported before such a switch.  But as I
said, a submission of liSight will increase its chance to get ported
sooner than later.  (Note, I will not be the one to make any of such
decisions, but my vote will probably weigh something in these matters.)

[1] http://lisight.sourceforge.net/
-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/



