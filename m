Message-Id: <200401132307.i0DN7Dr4007584@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: protocol driver (dis)association via sysfs
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 13 15:08:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There was the topic of user-triggered logout for sbp2 brought up
in linux1394-user (again). This idea is inspired by the iPod
which seems to react on SBP-2 logout, displaying a message that
the plug can be pulled.

A very similar feature would be useful for USB storage devices. I
own a flash memory stick that turns off a LED when "ejected"
under Windows.

Therefore I wondered if the Linux Driver Model provides a generic
means to request a driver to disconnect from a device. A quick
search turned this one up:
http://marc.theaimsgroup.com/?l=linux-usb-devel&m=106536757907671
Translated to IEEE 1394,
  rm "$sysfs/bus/ieee1394/drivers/sbp2/$unit"
would mean a request for sbp2 to disassociate from device $unit.

Another idea would be to implement a different SBP-2 login
policy. Instead of log in into everything SBP-2 capable found on
the 1394 network, log in only when the administrator requests it
for a specific unit. (The alternative policy could be a module
load parameter or compile time option.) The administrator's
method to say 'log in, now!' would be, following the above logic:
  ln -s "$sysfs/devices/$bus/$adapter/$fwhost/$node/$unit" \
        "$sysfs/bus/ieee1394/drivers/sbp2/"
This way it looks actually more like changing the nodemanager's
policy than that of the sbp2 driver, doesn't it?

A different possibility was a read/writeable attribute in the
sysfs directory of an SBP-2 capable unit, e.g. named
"login_status", as a means to display and change the login status
from userspace. The sbp2 driver had to take care of that
attribute; alas it would therefore be an SBP-2 speciality,
different from any possible solutions for the similar task with
other hot-pluggable devices.

Excuse me if I'm talking rubbish here. Also don't expect a patch
from me implementing these features anytime soon. :-)
-- 
Stefan Richter
-=====-=-=-- ---= -==-=
http://arcgraph.de/sr/




