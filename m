Subject: r1179 / r 1174 (sbp2) works again
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
Message-Id: <1078168075.28980.11.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 11:17:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Just tested r1179 from SVN and it all works again without problems
(except for my problematic CD-RW drive of course, which btw I can not
get to live at all anymore).

Unplugging and plugging cables makes sbp2 keep on counting up the scsi
adapter number. Ben, have you any idea when your proposed solution for
this is in mainline or the mm tree? I think the hotplug script is
getting confused with the high adapter numbers:

Mar  1 19:52:57 paragon scsi.agent[28033]: how to add device type= at
/devices/pci0000:00/0000:00:1e.0/0000:02:0b.2/fw-host1/0030e001700104bf/0030e001700104bf-0/host8/8:0:0:0 ??

Jurgen





