Message-Id: <200412280103.iBS13YQN003315@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: A solution for bus resets
In-Reply-To: <41D097D4.7010408@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 27 17:04:04 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: ppercot@free.fr

I wrote:
> What still puzzles me is why your additional pause helps in kernel 2.4 
> but not in kernel 2.6.

Furthermore, the theory that the disk gives an incomplete ROM
before the reset from nodemgr_do_irm_duties() but gives a
complete one if we wait long enough after this reset is
contradicted by the evidence of November, i.e. that it also helps
to completely skip the else block in nodemgr_do_irm_duties().
-- 
Stefan Richter
-=====-=-=-- ==-- ===--
http://arcgraph.de/sr/




