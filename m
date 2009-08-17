Message-ID: <4A896409.3090803@s5r6.in-berlin.de>
Date: Mon, 17 Aug 2009 16:07:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
In-Reply-To: <9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> On Aug 17, 2009, at 3:25 AM, Stefan Richter wrote:
>> Also, shouldn't we handle all remaining pending events from this  
>> device first before we close it?
> 
> It looks to me like there can't be any additional pending events once  
> you get a EPOLLHP (but I could be confused).

If the client doesn't wake up and read() each event immediately, I'd
think that the "is being shut down" condition could become true with
unread events still in the queue.  Events on the multi purpose ioctl_fd
and at the isochronous I/O fd would still be interesting then.

BTW, we also need to update libraw1394's handle->iso.filename if that
file becomes inaccessible due to topology change.

Besides, shouldn't the kernel continue to accept and process ioctl()s to
device files of vanished nodes if the ioctl()s aren't directly
peer-to-peer I/O related?  (Or rather, everything which is not tied to a
bus generation, notably isochronous I/O.)  We need to take care though
that we don't break assumptions in higher-level firewire-cdev clients
like libdc1394...
-- 
Stefan Richter
-=====-==--= =--- =---=
http://arcgraph.de/sr/



