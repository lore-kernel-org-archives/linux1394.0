From: Ben Collins <bcollins@debian.org>
Subject: Major changes coming to trunk
Message-ID: <20030306163906.GC6945@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 08:41:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

If anyone wants to backport things from trunk to linux-2.4 branch and
wants it to be easy, they might want to do it now :)

I am about to start converting trunk to the new sysfs interface.
IEEE-1394 will become a legitimate bus in the sysfs interface,
ohci1394/pcilynx will provide buses with devices and the drivers like
sbp2/video1394/dv1394/amdtp will provide drivers for the devices on the
bus.

This will pretty much change all code we use to handle probing and
matching devices as it is now. In the end, it will make it easier for
things like ALSA and V4L to provide ieee1394 drivers outside of the 1394
driver tree and it will make us less of a gimp in the 2.5 kernel.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



