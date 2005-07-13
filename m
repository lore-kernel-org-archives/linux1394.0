Message-ID: <42D59F4F.7030306@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [SVN-Commits] rev 1310 - trunk
References: <E1Dsjgw-0004Du-27@bristol.phunnypharm.org>
In-Reply-To: <E1Dsjgw-0004Du-27@bristol.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 13 16:12:31 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

> Modified:
>    trunk/sbp2.c
>    trunk/sbp2.h
> Log:
> Merge TYPE_RBC and 10byte removal patch from scsi maintainers. Added more
> cleanups, to remove unused code.

That's all nice and well. What's left to do now is to make scsi or sd fit
for the real world: SBP-2 bridges that give funny responses which let the
scsi code crash.

Anyway. It can't hurt if that dangerous code gets a little more exposure
to testers.

>  			/*
> -			 * Check for Simple Direct Access Device and change it to TYPE_DISK
> -			 */
> -			if ((scsi_buf[0] & 0x1f) == TYPE_RBC) {
> -				SBP2_DEBUG("Changing TYPE_RBC to TYPE_DISK");
> -				scsi_buf[0] &= 0xe0;
> -			}

For those who didn't follow the related discussion very closely: These few
removed lines expose a change of the kernel's interface to userspace.
Existing hotplug scripts (which are different from distro to distro to make
matters worse) will cease to auto-load sd_mod for most SBP-2 harddisks.
-- 
Stefan Richter
-=====-=-=-= -=== -===-
http://arcgraph.de/sr/

