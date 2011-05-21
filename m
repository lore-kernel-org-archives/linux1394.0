Date: Sat, 21 May 2011 18:09:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 2.6.39
Message-ID: <20110521180902.6bd9be99@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux 2.6.39 has been released a few days ago.  Since 2.6.38, the firewire
drivers received a few small fixes and code improvements, and a new driver
was added.

firewire-core:
  - Increase the default timeout of outbound split transactions from
    100 ms to 2000 ms.  This is mostly just relevant to some audio devices
    for which the FFADO drivers used to increase this timeout.
  - Try to probe even nodes whose self-ID packet does not have the
    "link active" bit set.  Some rare devices wrongly have this bit off
    and were therefore not recognized.
  - Fix the FW_CDEV_IOC_ADD/REMOVE_DESCRIPTOR ioctl()s which did not
    update the local Config ROM properly since kernel 2.6.36 if called in
    repetition.  Also fixed in Linux 2.6.38.6.

snd-firewire-speakers:
  - New ALSA driver for LaCie FireWire Speakers.  Also has got some
    experimental support for Griffin FireWave.

-- 
Stefan Richter
-=====-==-== -=-= =-=-=
http://arcgraph.de/sr/



