Message-ID: <435B7411.3080704@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 patch queue
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 23 04:30:30 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@modernduck.com>

Ben,

could you add the following patches to git for akpm to pull?

I tested everything again under 2.6.14-rc5. The RBC handling by SCSI
high-level is now properly working on 3 different HDD bridges and 3
different CD_ROM bridges. I have two more HDD bridges which I could not
fully test at the moment because they are not properly working for other
reasons (inquiry bug in SCSI core on one disk, buggy PHY on the other
disk; but the RBC changes do at least not cause more harm with these
disks, i.e. no kernel crashes in SCSI high-level anymore).

sbp2: fix sbp2_command_orb_inuse locking
http://marc.theaimsgroup.com/?l=linux1394-devel&m=112809698707460
I will repost that patch for your convenience and add my Signed-off-by,
now that I am listed as maintainer. This patch may even go straight to
Linus. Perhaps to stable@kernel.org too if it comes too late for 2.6.14.

sbp2 merges: remove TYPE_RBC and 10byte handling
http://marc.theaimsgroup.com/?l=linux1394-devel&m=112785243602303
http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commit;h=e61935d453acd5f7f22cfc3aac4280bfc0683eda

sbp2 merges: remove tracking of device type
http://marc.theaimsgroup.com/?l=linux1394-devel&m=112785249412770
http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commit;h=2b615b97d57c2b778be952357deaf5c287d97777

Thanks,
-- 
Stefan Richter
-=====-=-=-= =-=- =-===
http://arcgraph.de/sr/



