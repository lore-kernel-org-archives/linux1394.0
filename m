Message-ID: <431B8C00.1000008@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [2.6.13] ieee1394: sbp2: aborting sbp2 command
References: <20050904141732.2e8f108c.akpm@osdl.org>
In-Reply-To: <20050904141732.2e8f108c.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep  4 17:07:22 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>, Jan De Luyck <lkml@kcore.org>

Andrew Morton wrote:
> Begin forwarded message:
> Date: Sat, 3 Sep 2005 16:14:14 +0200
> From: Jan De Luyck <lkml@kcore.org>
[...]
> Using the sbp2 module with serialize_io=1 fixes the problem,

Then it is more likely the fault of the bridge's firmware.

> but it's also quite slow.

How slow? Are there still 'aborting sbp2 command' messages?

"hdparm -tT /dev/sdX" should show about 23 MByte/s with modern 3.5" 
FireWire harddisks at S400 under Linux.
-- 
Stefan Richter
-=====-=-=-= =--= --=-=
http://arcgraph.de/sr/



