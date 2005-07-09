Message-Id: <200507092226.j69MQI5Y019342@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] add locking to sbp2scsi_reset (merge from 2.6.13)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 15:27:05 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Taken from a patch by Jeff Garzik, committed to Linus' tree on June 17:
> allow sleeping in ->eh_device_reset_handler()

As far as I can tell, this is the last lag of our repo behind 2.6.13-rc2
except for the TYPE_RBC stuff in sbp2.[ch]. The rest of the diff between
ours and Linus' tree seem to be updates on our side that need to be
pushed to Linus.

I will test my SBP-2 gadgets with the TYPE_RBC change later today.
-- 
Stefan Richter
-=====-=-=-= -=== -=-=-
http://arcgraph.de/sr/




