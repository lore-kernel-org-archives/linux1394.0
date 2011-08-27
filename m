Date: Sat, 27 Aug 2011 15:32:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/3] firewire: sbp2: cleanups
Message-ID: <20110827153217.4a7c5e41@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Following as replies:

	firewire: sbp2: remove obsolete reference counting
	firewire: sbp2: move some code to more sensible places
	firewire: sbp2: fold two functions into one

counting.patch |diffstat -p1 -w72
 drivers/firewire/sbp2.c |  256 +++++++++++++++++-----------------------
 1 file changed, 112 insertions(+), 144 deletions(-)
-- 
Stefan Richter
-=====-==-== =--- ==-==
http://arcgraph.de/sr/



