Date: Mon, 31 Mar 2014 17:26:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: drivers/firewire/ patch backlog
Message-ID: <20140331172631.68a66781@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: peter@hurleysoftware.com

Hi all,

you may have noticed that I missed to build up a for-next queue of patches
to be merged in the (now open) merge window before 3.15-rc1.  And I
haven't responded to some of the patches that were posted throughout March,
and even February.  Sorry for that; I have been too busy at the dayjob.
This should turn out somewhat better during April.

One thing which I would like to solve still in the 3.15-rc timeframe is
the FW643-e2 initialization issue.  My FW643-e and FW643-e2 cards have in
common that I have not observed the issue on them so far, and that they
have just two physical beta ports per chip.  Soon I will probably get
another FW643(-e2 maybe) card with 2 beta and 1 alpha port.  Maybe that
card will behave differently, or maybe not.  Meanwhile, if Peter finds out
more about the cause --- or can confirm empirically that the msleep-to-
usleep_range change in ohci_enable is effective and necessary on current
kernels ---, we can of course go ahead with a patch without me needing to
reproduce it independently.
-- 
Stefan Richter
-=====-====- --== =====
http://arcgraph.de/sr/



