Message-Id: <200509230036.j8N0asLN014187@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH linux1394-svn] sbp2 SVN vs Linus differences: hotunplug
 update
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 17:39:59 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: scjody@modernduck.com, bcollins@debian.org

I wrote:
> The following patch updates the hot-unplug and module removal fixes that were
> already committed to linux1394's repo to the version that was submitted
> to mainline.

After applying this patch, sbp2.c cannot be used in 2.6.13 anymore due
to SCSI core's API change.

That's not a big deal though since 2.6.13 seems not to be a particular
popular release.
-- 
Stefan Richter
-=====-=-=-= =--= =-===
http://arcgraph.de/sr/




