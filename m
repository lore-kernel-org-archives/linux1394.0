Message-Id: <200403022154.i22LsPoV009470@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: nodemgr problems
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 14:08:04 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 29 Feb, I wrote:
> when I have one disk attached, sbp2 is loaded and logged in,
> and i plug in (or remove) another disk, this happens:
> Feb 29 17:58:30 shuttle kernel: Unable to handle kernel NULL pointer dereference
> Feb 29 17:58:30 shuttle kernel: Process knodemgrd_0

Looks like one of the last few updates in the trunk fixed this.

Certain problems with hotplugging and >1 disks remain, perhaps
related to interaction with scsi. But I did not look into this
close enough yet.
-- 
Stefan Richter
-=====-=-=-- --== ---=-
http://arcgraph.de/sr/




