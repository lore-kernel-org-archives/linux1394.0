Message-ID: <41DEF744.5020604@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [Bugme-new] [Bug 4004] New: kernel can't detect ipod
References: <20050107102833.4684e5cf.akpm@osdl.org>
In-Reply-To: <20050107102833.4684e5cf.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  7 12:57:09 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>

Andrew Morton wrote:
> http://bugme.osdl.org/show_bug.cgi?id=4004
...
> nodemgr_do_irm_duties() in drivers/ieee1394/nodemgr.c 

The problem is old. It probably boils down to ieee1394 not being aware
of SBP-2 clause 7.1 on one hand and some SBP-2 devices like some iPod
revisions being easily disturbed by a "force-root" bus reset.

The workaround came to our knowledge just recently in November. It is
not an acceptable fix since it removes functionality necessary for
isochronous FireWire operation. A proper fix of nodemgr requires further
consideration. (I currently believe nodemgr's device updater should be
rewritten in multithreaded fashion.)

A clean workaround which is faster to implement would be to disable IRM
functionality on the basis of a new module load parameter to ieee1394.
This requires small changes to ieee1394, ohci1394, pcilynx. (IRM
functionality in nodemgr and perhaps other places of ieee1394 has to be
made conditional. Furthermore, the flag IRMC must not be set in
ohci1394's and pcilynx's initialization if IRM is disabled.)
-- 
Stefan Richter
-=====-=-=-= ---= --===
http://arcgraph.de/sr/



