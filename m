Message-Id: <200401151935.i0FJZAwb024673@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 2.4.23, IDE->FW harddisk, sbp2, and system freeze
In-Reply-To: <20040115133553.GK1159@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 15 11:36:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> I know for sure that fat32 is horrible on sbp2.

It is, indeed. But is it any better on e.g. an IDE disk?

> That may be causing some of the problems.

Fat32 caused performance problems in my experience, but no
stability problems. Though I don't know how stable an NFS server
runs on fat32. On the other hand, an NFS server won't cause
aborted SCSI commands.
-- 
Stefan Richter
-=====-=-=-- ---= -====
http://arcgraph.de/sr/




