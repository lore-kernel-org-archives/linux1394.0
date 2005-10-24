From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 patch queue
Message-ID: <20051024143135.GF1839@swissdisk.com>
References: <435B7411.3080704@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <435B7411.3080704@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 24 08:40:52 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@modernduck.com>

Will do.
On Sun, Oct 23, 2005 at 01:29:21PM +0200, Stefan Richter wrote:
> Ben,
> 
> could you add the following patches to git for akpm to pull?
> 
> I tested everything again under 2.6.14-rc5. The RBC handling by SCSI
> high-level is now properly working on 3 different HDD bridges and 3
> different CD_ROM bridges. I have two more HDD bridges which I could not
> fully test at the moment because they are not properly working for other
> reasons (inquiry bug in SCSI core on one disk, buggy PHY on the other
> disk; but the RBC changes do at least not cause more harm with these
> disks, i.e. no kernel crashes in SCSI high-level anymore).
> 
> sbp2: fix sbp2_command_orb_inuse locking
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=112809698707460
> I will repost that patch for your convenience and add my Signed-off-by,
> now that I am listed as maintainer. This patch may even go straight to
> Linus. Perhaps to stable@kernel.org too if it comes too late for 2.6.14.
> 
> sbp2 merges: remove TYPE_RBC and 10byte handling
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=112785243602303
> http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commit;h=e61935d453acd5f7f22cfc3aac4280bfc0683eda
> 
> sbp2 merges: remove tracking of device type
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=112785249412770
> http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commit;h=2b615b97d57c2b778be952357deaf5c287d97777
> 
> Thanks,
> -- 
> Stefan Richter
> -=====-=-=-= =-=- =-===
> http://arcgraph.de/sr/

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



