Message-Id: <200304292207.h3TM7buh003261@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2: initial bus scan gone
In-Reply-To: <20030428221042.GJ20083@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 29 15:08:11 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 28 Apr, Ben Collins wrote:
> In actuality, sbp2's usage count goes up when a disk is mounted, which
> is correct, but ohci1394's usage count does not. IMO, the host adapter
> to the disk also needs to increment usage count in this case. However,
> the scsi subsystem doesn't seem to have a way for us to get a callback
> when the disk's usage is incremented.

Could (and should) sbp2 login into and logout of a SBP-2 device
trigger an increment / decrement of the usage count of the
1394 low-level driver?
-- 
Stefan Richter
-=====-=--== -=-- ===-=
http://arcgraph.de/sr/




