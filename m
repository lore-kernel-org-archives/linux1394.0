From: Ivan Milicin <ivanm@fx.ro>
Reply-To: ivanm@fx.ro
Subject: sbp2 isue in config-rom branch
Message-ID: <Pine.LNX.4.44.0401222242320.1320-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 23 08:48:25 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I've tried to run the config-rom branch after the last
updates from svn and the sbp looks broken. I couldn't even
see the HDD node in /proc/bus/ieee1394/devices.

With the previous version I've tried eth1394 in the same
time with sbp2 and it gives up after some BUSRESET's. 
How close is the config-rom branch to handle eth1394
and sbp2 at the same time?

Ivan





