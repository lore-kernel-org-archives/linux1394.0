Message-ID: <44395E36.3070501@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  9 12:21:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2006-01-21:
> Let the ieee1394 core select a suitable 1394 address range for sbp2's
> status FIFO instead of using a fixed range. Since the core only selects
> addresses which are guaranteed to be out of the "physical range" as per
> OHCI 1.1, this patch also fixes an old bug:
> 
> OHCI controllers which implement a writeable PhysicalUpperBound register
> included sbp2's status FIFO in the physical range. That way sbp2 was
> never notified of a succesful login and always failed after timeout.
> Affected OHCI host adapters include ALi and Fujitsu controllers.
> 
> As another side effect of this patch, the status FIFO is no longer
> located in a range for which OHCI chips perform "posted writes". Each
> status write now requires a response subaction. But since large data
> transfers involve only few status writes, there is no measurable
> decrease of I/O throughput. What's more, the status FIFO is now safe
> from potential host bus errors. Nevertheless, posted writes could be
> re-enabled by extensions to the ARM features of the 1394 stack.

In other words, status writes were performed as unified transactions 
under Linux 2.6.15 and before and are now being performed as normal 
transactions.

It turned out that this change may irritate Prolific PL-3507 based 
devices: http://bugzilla.kernel.org/show_bug.cgi?id=6356
When the bridge grants the login via write request to the PC's status 
FIFO, it seems to insist on an ack_complete instead of ack_pending plus 
a write response. With this status FIFO patch, the device in question 
does not accept SCSI commands after it granted the login.

I plan to put a series of patches together wich moves sbp2's status FIFO 
back into an area suitable for unified transactions --- on OHCI hosts at 
least. Is PCILynx able to complete incoming write requests as unified 
transactions? Or more generally spoken, is there somewhere programming 
information available for PCILynx? I found only a datasheet with 
hardware information.
-- 
Stefan Richter
-=====-=-==- -=-- -=--=
http://arcgraph.de/sr/



