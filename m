Message-ID: <41CAC58F.7010909@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: External Firewire drive not mountable using submount
References: <200412201110.26935.v.augustin@web.de> <200412230826.50410.v.augustin@web.de>
In-Reply-To: <200412230826.50410.v.augustin@web.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 23 05:19:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Volker Augustin wrote:
> Is anyone on this list currently working on the drivers or is
> firewire more or less unmaintained?

The FireWire drivers collection is definitively maintained. But as you
know, there are still various issues with SBP-2 support under kernel
2.6, and there has been little actual progress so far since 2.6.0.

The problem is that sbp2 is heavily interacting with other kernel parts
(AFAIK some code underlying to networking via the ieee1394 transaction
layer; and of course the whole scsi subsystem, and block I/O via scsi).
Alas the man with the most expertise in sbp2, Ben Collins, has other
commitments now. Nevertheless I believe the people around here are still
willing to go after those sbp2 problems, especially as soon as one has
been well identified and isolated and personal time budgets permit.

> So far I have come across numerous reports on this issue all over
> the net. Still there seems to be no better suggestions that to stick
> with kernel 2.4 or using external USB drives instead.

Are those reports and suggestions specifically relating to submount, or
just to SBP-2 support in general? (BTW, there is still a considerable
userbase interested in SBP-2, under kernel 2.6 of course, despite the
omnipresence of USB 2.0 and the obvious market failure of IEEE 1394b.)

Submount is entirely new to me personally. I used to have supermount-ng
on one of my machines but nearly never used it for SBP-2 devices. When I
switched this PC to Linux 2.6, I found supermount-ng to cause problems
with a IDE DVD-ROM and never researched it again since.

> I would really like to help in fixing this problem by providing good
> debugging information. But without any interest by any of the developers
> and no in-depth knowledge on what information would be useful it looks
> like it's going to be a big waste of time.

On the other hand, useful debug information is helpful to get developers
interested in the first place. Would you be willing to start with a
description of the circumstances under which the problem appears?
 - hardware used
 - kernel version, patches etc.
 - how does manual mounting work compared to automounting
 - important syslog output
 - whether the problems appear randomly or with a clear pattern
 - which level of functionality seems to be the problematic one

As an orientation for you, hardware and software has to go through the
following until full operation (from memory, I hope I got the order right):
 - ohci1394 or pcilynx driver is bound to the host adapter and
   initializes it
 - lowest level self-configuration of the 1394 bus, all nodes broadcast
   identification which can be shown by gscanbus (so-called selfID)
 - ieee1394 driver makes sure that the bus is configured properly
   for isochronous transfers (not required for SBP-2)
 - ieee1394 driver queries all nodes for further information about their
   functionality (so-called config ROM), associates protocol drivers
   like sbp2 with them
 - hotplug userspace scripts load high-level drivers if required
 - sbp2 further scans the config ROM, then tries to log in into a unit
 - sbp2 adds host and device data structures to the scsi subsystem
 - scsi scans the pseudo SCSI bus (SCSI inquiry)
 - scsi associates scsi high-level drivers like sd with the devices
 - partition table is read
 - userspace may mount filesystems on partitions of the disk (or in your
   case, userspace together with the submount kernel extension)
 - I/O on filesystem level

You wrote in your initial post about problems to recognize partitions
(takes a few attempts with fdisk -l, then succeeds, and later fails
again after filesystems were mounted). Now it is important to identify
what action happened when and where were first signs of possible trouble.

In order to further isolate the cause after this first diagnosis, it
could become useful to try a better reproducable software environment,
like the current -rc kernel from kernel.org together with 1394 drivers
from linux1394.org, and this without submount as well as with submount
in case submount has not already been ruled out as an interfering factor.
-- 
Stefan Richter
-=====-=-=-- ==-- =-===
http://arcgraph.de/sr/



