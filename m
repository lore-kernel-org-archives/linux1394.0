From: Ben Collins <bcollins@debian.org>
Subject: New sysfs features for ieee1394
Message-ID: <20040219155737.GM456@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 08:19:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've added two long needed features under the sysfs stuff for ieee1394.
All unit-directories now have an "ignore_driver" attribute.

If you write a "1" to this file, the unit-directory will not bind to any
drivers. If it is attached to one, it will be unbound immediately. This
is _sticky_, even across bus resets and unplug/plug (thanks to our new
node info retention).

You must write a "0" to this file to disable this, or of course you can
unload the ieee1394 modules and reload them. This is useful to keep the
sbp2 driver from trying to use devices on a multi-host bus, or similar.

The other new file is /sys/bus/ieee1394/rescan

This is only useful if you just disabled "ignore_driver" for a unit
directory, in which case you can cause the device model to rescan all
devices for drivers. This is not the same as a bus reset, since all it
does is the driver attachment. So could do:

modprobe sbp2
(play with device on this system)
echo 1 > /sys/bus/ieee1394/devices/XXXXXXX-1/ignore_driver
(play with device on another system)
echo 0 > /sys/bus/ieee1394/devices/XXXXXXX-1/ignore_driver
echo 1 > /sys/bus/ieee1394/rescan
(sbp2 reattaches to device)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



