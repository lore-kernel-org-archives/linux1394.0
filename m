Date: Mon, 3 Mar 2014 23:21:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/3] marginal locking changes in firewire-sbp2
Message-ID: <20140303232147.75c38ef5@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Coming in subsequent messages:  A fix, a lock accessor downgrade, and
decoupling of firewire-sbp2's from -core's locks.

    [PATCH 1/3] firewire: sbp2: protect a reference counter properly
    [PATCH 2/3] firewire: sbp2: replace some spin_lock_irqsave by spin_lock_irq
    [PATCH 3/3] firewire: sbp2: replace card lock by target lock

 sbp2.c |   67 +++++++++++++++++++++++++--------------------------------
 1 file changed, 30 insertions(+), 37 deletions(-)
-- 
Stefan Richter
-=====-====- --== ---==
http://arcgraph.de/sr/



