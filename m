Message-Id: <200212122140.gBCLefmj017070@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: status of 1394 in 2.5
In-Reply-To: <20021211215815.GA1087@shookay.newview.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 12 13:42:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mathieu@newview.com
Cc: linux1394-devel@lists.sourceforge.net

On 11 Dec, Mathieu Chouquet-Stringer wrote:
> is there any procedure to unplug a sbp2 device (umount it
> and ...)?

1. umount ...
2. unplug the drive
3. rescan-scsi-bus.sh -r

The nodemgr may trip over invalid pointers sometimes when nodes
are added or removed.
-- 
Stefan Richter
-=====-=--=- ==-- -==--
http://arcgraph.de/sr/




