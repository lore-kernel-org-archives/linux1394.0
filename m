Message-ID: <4D2B333E.5040500@ladisch.de>
Date: Mon, 10 Jan 2011 17:26:38 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 0/3] firewire: cdev: remove fw_cancel_transaction()
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This patch series prevents cdev from cancelling transactions
before the controller is done accessing their DMA data.

Now the last remaining user of fw_cancel_transaction() is the
SBP driver.



