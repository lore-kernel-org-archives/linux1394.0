Mime-Version: 1.0 (Apple Message framework v552)
Subject: Linux-Firewire based IDE Raid System
From: Laszlo Kiss <lkiss@deltaprime.com>
Message-Id: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 26 20:08:08 2003
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'd like to ask those of you knowledgeable about the Firewire spec,
whether it would be possible to create a Linux based storage solution
that would simply appear to its users as if it was a Firewire drive.

I am interested in building a RAID storage solution on a PC platform
running Linux that would appear to its users as if it was nothing but
a beefy Firewire drive.

The RAID component would be based on the Adaptec 2400A hardware RAID
PCI controller card. This card is known to work on Linux systems. Then
add to the PC a Firewire interface card which presumable works with the
Firewire drivers available on this site.

I envision the driver of the Adaptec 2400A card talking at the kernel
level with the Firewire card driver directly. These connected drivers 
would
essentially perform protocol translation Firewire <--> RAID. The RAID
storage would NOT need to appear to the local Linux system. In fact,
I hope all I'd need is a netboot capable network card that loads just
enough of the Linux system to accomplish the task at hand.

As the standards are evolving this solution could be evolved to cover
Firewire 800, FibreChannel.

An equivalent off the shelf solution (w/o HDs) is about $2,500. A bit
over my budget. However, if the necessary software is available GPL,
such a beast would cost about $500-$700 (w/o HDs) depending on what PC
motherboard hardware is being used.

Any input would be appreciated.


Laszlo




