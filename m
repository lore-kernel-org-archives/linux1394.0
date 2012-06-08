From: Bram Bouwens <bram@bouwens.org>
Subject: Firewire cameras "disappear" on log out?
Date: Fri, 8 Jun 2012 14:17:23 +0000 (UTC)
Message-ID: <loom.20120608T160333-743@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

We have set up an experimental situation with 2 firewire cameras on a Linux box.
They do work, both with coriander and our measurement program. But when the
user is logged out from the (X) console, they disappear, i.e. the /dev/fw1 and 2
are no longer there. Also firecontrol only sees 1 node on the bus.
When the user logs in again, they don't reappear until the cable is unplugged
and plugged in again.

Does this make sense? IMHO it makes perfect sense to run our measurements
from a background process or remotely, no need to have a user on the console.

Details: 
- Scientific Linux CERN SLC release 6.2, kernel 2.6.32-220.4.1.el6.x86_64
- AVT Pike F100B cameras

On logout there are errors: 

Jun  8 15:29:30 pcxx abrt[13551]: saved core dump of pid 2652 (/usr/bin/Xorg) to
/var/spool/abrt/ccpp-2012-06-08-15:29:29-2652.new/coredump (37335040 bytes)
Jun  8 15:29:30 pcxx abrtd: Directory 'ccpp-2012-06-08-15:29:29-2652' creation
detected
Jun  8 15:29:30 pcxx NetworkManager[1778]: <error> [1339162170.813070]
[nm-manager.c:1360] user_proxy_init(): could not init user settings proxy: (3)
Could not get owner of name 'org.freedesktop.NetworkManagerUserSettings': no
such name

When plugging in the cameras again:

Jun  8 15:52:41 pcxx kernel: firewire_core: created device fw1: GUID
000a47011008106c, S400
Jun  8 15:52:41 pcxx kernel: firewire_core: created device fw2: GUID
000a470110073069, S400
Jun  8 15:52:41 pcxx kernel: firewire_core: phy config: card 0, new root=ffc1,
gap_count=63

Any other info needed?

Regards,

Bram Bouwens





