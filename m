Message-Id: <200312142220.hBEMKhQC029331@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ieee1394 / sbp2 problem accessing iBook in target disk mode
In-Reply-To: <20031213.003321.715669082.rene.rebe@gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 14 14:21:01 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: rene.rebe@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

On 13 Dec, Rene Rebe wrote:
>> A while ago I could successfully mount an OSX partition of a
>> TiBook in target disk mode. I do not remember which kernel I
>> used then, maybe 2.4.19.

Note that I did transfer just e few blocks then. I did not test
the stability of data transfers.

> Could you retest with current code?

This is not possible now, perhaps in January.

With the SBP-2 gadgets I have available here, I saw problems with
sbp2 that lead to aborted SCSI commands in revisions sometime
after the sync to kernel 2.4.19. These issues were resolved with
a revision that appeared in kernel 2.4.21, at least for me and
several other people.

If you have the time, you might implant the old ieee1394 sources
from kernel 2.4.19 into your current kernel and test them with
the iBook target disk. In case you want to fetch the sources from
linux1394.org, that was revision 530.
http://www.linux1394.org/viewcvs/ieee1394/trunk/?rev=530
(The trunk was still for kernel 2.4 at this time.) Of course such
old revisions have problems on their own, like some nasty nodemgr
bugs.

Furthermore, look if there is a firmware update available for the
iBook in question and try to find out if such an update adresses
target disk mode.
-- 
Stefan Richter
-=====-=--== ==-- -===-
http://arcgraph.de/sr/




