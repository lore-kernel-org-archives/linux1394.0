Date: Wed, 3 Oct 2012 19:15:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 3.6
Message-ID: <20121003191554.5a9c5ea8@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Dear all,

Linux kernel 3.6 has been released last Sunday.  It brings a few small
fixes and optimizations to the firewire drivers
[http://marc.info/?l=linux1394-devel&m=134355348001969] and a new sysfs
attribute "/sys/bus/firewire/devices/fw[0-9]*/is_local" which can for
example be used to set special ownership of local nodes' /dev/fw* files
when they are created and launch target-like usermode drivers.

While there aren't many news to report about the firewire kernel drivers,
there is a big release of the FFADO project to celebrate:  v2.1.0 of the
Free FireWire Audio Drivers has been released on September 18th, with
largely expanded hardware support and many improvements.
[http://www.ffado.org/?q=release/2.1.0]

Enjoy,
-- 
Stefan Richter
-=====-===-- =-=- ---==
http://arcgraph.de/sr/



