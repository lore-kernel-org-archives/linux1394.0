From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 1394b
Message-ID: <000101c285ba$84b01a20$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <002601c285a0$9b446e90$b50aa8c0@mknecht>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 09:39:06 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm not even sure that setting the bus up with a 1394b adapter is supposed
to be _that_ transparent...

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Mark
Knecht
Sent: Wednesday, November 06, 2002 6:27 AM
To: blah@tesco.net; linux1394-devel@lists.sourceforge.net
Subject: RE: 1394b


What 1394b Adapter card is this? This is likely the first OHCI controller
tested here for 1394b, so it would be good to get a couple more spread
around to see if the problems are consistent. I'll but one if you can tell
me where to get it.

Thanks

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of
blah@tesco.net
Sent: Tuesday, November 05, 2002 4:14 AM
To: linux1394-devel@lists.sourceforge.net
Subject: 1394b


I have a 1394b card which I would like to try to get working properly with
Linux (although my OHCI knowledge is poor!).

To set the scene: with RH8, when I plug in a 1394b SBP device, the config
ROM is read at S400. The ORB pointer is written (again at S400) but the
login ORB fetch fails with an address error, the host then comes up with:
sbp2: Error logging into SBP-2 device - login timed-out
sbp2: sbp2_login_device failed

I've then modified the two places in the source code where SPEED_400 occurs:
ieee1394_core.c appears to assume a maximim of S400 in the speed map and
sbp2.c also can also limit the maximum speed). The config ROM reads don't
show up on the bus analyser (presuambly because they are S800) but the login
still fails (presuambly because of the ORB fetch that failed at S400).

Any ideas as to where to go from here?




-------------------------------------------------------
This sf.net email is sponsored by: See the NEW Palm
Tungsten T handheld. Power & Color in a compact size!
http://ads.sourceforge.net/cgi-bin/redirect.pl?palm0001en
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




-------------------------------------------------------
This sf.net email is sponsored by: See the NEW Palm
Tungsten T handheld. Power & Color in a compact size!
http://ads.sourceforge.net/cgi-bin/redirect.pl?palm0001en
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





