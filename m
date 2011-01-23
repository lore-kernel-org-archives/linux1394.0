Date: Sun, 23 Jan 2011 12:43:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: fix card->reset_jiffies overflow
Message-ID: <20110123124322.1de3ad3e@stein>
In-Reply-To: <1295705103.22847.1416647805@webmail.messagingengine.com>
References: <1295705103.22847.1416647805@webmail.messagingengine.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 22 Clemens Ladisch wrote:
> On a 32-bit machine with, e.g., HZ=1000, jiffies will overflow after
> about 50 days, so if there are between 25 and 50 days between bus
> resets, the card->reset_jiffies comparisons can get wrong results.
> 
> To fix this, ensure that this timestamp always uses 64 bits.

Committed to linux1394-2.6.git master:

Clemens Ladisch (5):
      firewire: ohci: log dead DMA contexts
      firewire: cdev: remove unneeded idr_find() from complete_transaction()
      firewire: cdev: always wait for outbound transactions to complete
      firewire: cdev: remove unneeded reference
      firewire: core: fix card->reset_jiffies overflow

Thanks.  (Now I shall revisit the fw_cancel_transaction usage by fw-sbp2...)
-- 
Stefan Richter
-=====-==-== ---= =-===
http://arcgraph.de/sr/



