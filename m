Message-Id: <200309242111.h8OLBabg007275@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 and opengfs
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 14:12:21 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: francesco.gringoli@box.ing.unibs.it
Cc: linux1394-devel@lists.sourceforge.net

On 24 Sep, I wrote:
> http://cvs.sourceforge.net/viewcvs.py/opengfs/opengfs/kernel_patches/ieee1394/
> 
> This patch is 5 month old. I did not have a closer look into it,
> but its age suggests that parts of it may not work any more.

It does not apply any more.

This patch adds a host-reset function. In particular,

- a sbp2_logout_device() is performed before sbp2_login_device()
  is tried in sbp2_update().
  I guess this may be necessary to prevent confusion of the
  firmware of some dumber devices.

- a new sbp2_host_reset() function is implemented in which
  scsi_block_requests() is called. I think it is called for
  every device the sbp2 driver knows of.
  This function, like written in the patch, does not work
  with the current sbp2 driver anymore.

- scsi_unblock_requests() is called every time when the
  sbp2scsi_complete_all_commands() function returns.

Personally, I do not at all know how Linux' scsi works and what
benefits the scsi_block/unblock_requests have. The patch may work
again (and may still be needed) with the current sbp2 driver too,
provided someone updates the sbp2_host_reset() function and how
it is added to the struct hpsb_highlevel.

Maybe the author of the "IEEE1394/OpenGFS_HOWTO" knows the
details (or knows someone who knows the details) why these
blocks/unblocks are needed, and if they could be safely applied
to the official linux-2.4/sbp2.c, and if it is still needed in
linux-2.6. The HOWTO author is brian--at--mdrx.com.

The sbp2.h portion of the patch should probably moved to sbp2.c.
-- 
Stefan Richter
-=====-=--== =--= ==---
http://arcgraph.de/sr/




