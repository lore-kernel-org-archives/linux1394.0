From: <blah@tesco.net>
Subject: 1394b
MIME-Version: 1.0
Message-Id: <20021105121340.CLTD3351.mta2-svc.business.ntl.com@[10.137.101.71]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  5 04:14:06 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have a 1394b card which I would like to try to get working properly with Linux (although my OHCI knowledge is poor!).

To set the scene: with RH8, when I plug in a 1394b SBP device, the config ROM is read at S400. The ORB pointer is written (again at S400) but the login ORB fetch fails with an address error, the host then comes up with:
sbp2: Error logging into SBP-2 device - login timed-out
sbp2: sbp2_login_device failed

I've then modified the two places in the source code where SPEED_400 occurs:  ieee1394_core.c appears to assume a maximim of S400 in the speed map and sbp2.c also can also limit the maximum speed). The config ROM reads don't show up on the bus analyser (presuambly because they are S800) but the login still fails (presuambly because of the ORB fetch that failed at S400).

Any ideas as to where to go from here?





