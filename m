Subject: hotplug for raw1394, video1394, and dv1394
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1046874054.2350.793.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 06:25:20 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

My client had me add hotplug support to the raw1394 and dv1394 drivers
to load automatically for DV devices. However, there is no explicit
designation of a DV device based just on configROM data. I would have to
do an AV/C transaction (using FCP) to get the "signal mode" within the
hotplug probe callback in the module. I did not yet go to that extent.
Instead, I have simply allowed the raw1394 and dv1394 modules to match
on an AV/C directory entry in the config ROM. While doing so, I also
made the video1394 and raw1394  modules match on Digital Camera. Right
now, with multiple protocols bound to raw1394, it seems to only detect
the first one added (AV/C); I have to solve this.

Is it okay to submit this to subversion?

With a simple one line change to the ieee1394 hotplug agent, it will
load all matching modules. Also, with another small change to the
script, you can mkdir /etc/hotplug/ieee1394 and place scripts that match
the module name to do things automatically when a device is plugged. (I
have been working on a new version of dvgrab that provides online
preview and AV/C control.) I plan to suggest these changes to the Linux
hotplug project.






