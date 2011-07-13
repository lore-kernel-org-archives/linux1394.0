Date: Wed, 13 Jul 2011 20:05:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 3.0
Message-ID: <20110713200504.1cbb611e@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux 3.0-rc7 has been released on Monday.  Among the following
more visible changes to the IEEE 1394 kernel drivers, it contains a few
fixes and some optimizations regarding CPU utilization.

firewire-ohci:
  - Probing of the FireWire part on Pinnacle MovieBoard is disabled for
    now because it used to lock up the kernel.  Perhaps we can come up
    with a proper fix longer term, perhaps not.

firewire-sbp2:
  - Management of storage devices (connect, reconnect, disconnect) is now
    performed in parallel if there are two or more devices present.

snd-isight:
  - New ALSA driver for the microphones in Apple iSight FireWire webcams.
    It exposes front and rear microphone as a sound card with two PCM
    capture channels.  This supersedes an older out-of-the-mainline driver
    with the same function, called lisight, which depended on the removed
    ieee1394 driver stack.
-- 
Stefan Richter
-=====-==-== -=== -==-=
http://arcgraph.de/sr/



