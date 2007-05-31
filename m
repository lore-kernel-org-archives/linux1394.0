Message-ID: <465F195F.4010400@s5r6.in-berlin.de>
Date: Thu, 31 May 2007 20:52:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Implement suspend/resume PCI driver hooks.
References: <11805663954198-git-send-email-krh@redhat.com>
In-Reply-To: <11805663954198-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> It's a low-impact design, that just makes suspend/resume look like
> a bus reset to the upper level drivers, but it should be sufficient.

I just tested it on my old APM laptop with FireWire CardBus adapter.
The stack comes back after resume, but there are lots of low-level
errors when communicating with an SBP-2 disk after that.  One side
effect of these errors is that fw-sbp2 (or whatever) sometimes makes the
console unresponsive for a while.  Maybe fw-sbp2 sleeps in the context
of the shared workqueue when trying to log in; I have to look into this
sometime.  Neither leaving the disk connected during the suspend/resume
cycle nor plugging it in after the the cycle works too well.  Unloading
+ reloading fw-ohci cures it.

However, since it prevents the hangs with s2ram according to the report
from Marcus Better, I am going to let Linus pull this together with
other updates tomorrow or so.
-- 
Stefan Richter
-=====-=-=== -=-= =====
http://arcgraph.de/sr/



