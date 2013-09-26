Date: Thu, 26 Sep 2013 08:36:33 -0700
From: David Osguthorpe <david.osguthorpe@gmail.com>
Subject: libraw1394 and juju stack
Message-ID: <20130926153633.GA56496@mactelhm.local>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Hi

Im having a problem with a libraw1394 program after reboot - it does not find my cable box
- after performing a manual firewire cable unplug and plug in it works.

This is part of a MythTV setup - the firewire channel changer is an old program I found
on the MythTV sites (sa3250ch.c) updated for new devices and compiled (Im running ubuntu quantal).

It works fine after a manual plugout/plugin but straight after a reboot it cannot find the  cable box.

Ive understood that the firewire stack was updated to JuJu sometime ago - and under the devices
I can see /dev/fw0, fw1 and fw2 - and using the jujuutils lsfirewire I can see that /dev/fw1
is the cable box straight after reboot (no manual plugging).

Also using firewire-request from jujuutils I can send commands to the cable box straight after
reboot.

Ive tried a lot of googling around this - and found some code in gstreamer which scanned the
firewire bus similar to how the channel changer did it but seemed to do it more comprehensively
I updated the sa3205ch.c code to do this but still did not find the remote cable box - it only
finds the local firewire nodes.

The program starts with raw1394_new_handle() and uses raw1394_get_nodecount() to scan for nodes
- in addition to scanning ports with raw1394_get_port_info().

Does anybody have an idea what the issue is?

Is there some additional function to search for remote nodes?


Thanks

David



