Subject: libiec61883 DV status
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1098765216.2612.38.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 25 21:32:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
Cc: Charles Yates <charles.yates@pandora.be>

Well, I figured out some of my problems with rawiso DV transmission.
Basically, it worked with one of my DV devices but not the other. I
developed libiec61883 DV against my more finicky device (only?), and it
was working. In more recent months, I was only testing against my
trusty, very tolerable camera, which did not work!

Through various trial and error, I discovered and made one fix: the sid
(source nodeid) field of the cip header needs to be masked to remove the
bus id portion. 

Then, I narrowed down the other major problem due to the generation of
the syt field in the generic cip implementation in cip.c. When, I
replaced syt generation with something calculated as an offset to the
current cycle time (from Dan Maas' dvout.c), it worked - although the
image was slightly less stable than dvout. When I replaced all
packetization, dbc, and syt with Dan's algorithm it works solidly on
both devices.

So, as a workaround for now, until cip.c can be debugged further, I
encapsulated Dan's algorithm within a single #ifdef to make it easy to
turn off later.

So, this means over the next week, I will work on next libraw1394
release and first libiec61883 release.

+-DRD-+





