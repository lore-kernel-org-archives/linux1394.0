Message-Id: <200402282059.i1SKxdMl020650@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: trunk drivers freeze during/after init
In-Reply-To: <20040228204227.GB3337@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 13:11:12 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

> Are you sure that it isn't 1166 that works and 1167 that doesn't?

Yes, 1165 works (apart from another problem in nodemgr later;
a segfault after a topology change) but 1166 definitively gets
stuck obviously when the first packet is to be composed or sent.
-- 
Stefan Richter
-=====-=-=-- --=- ===--
http://arcgraph.de/sr/




