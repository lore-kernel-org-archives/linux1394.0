Date: Sat, 1 Oct 2011 10:07:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] fireware: ohci: add no msi quirk for o2micro controller
Message-ID: <20111001100711.64461142@stein>
In-Reply-To: <20110917151713.4eab6fb6@stein>
References: <1314758746-5254-1-git-send-email-ming.lei@canonical.com>
	<20110917151713.4eab6fb6@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> On Aug 31 ming.lei@canonical.com wrote:
> > This patch fixes the bug reported in the link below:
> > 
> > 	https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719

For the archive:  Besides the triple-function device
"FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:11f7] (rev 05) (prog-if 10 [OHCI])"
from bug 801719, also the dual-function device
"FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7] (rev 05) (prog-if 10 [OHCI])"
was affected.

The inability of their FireWire part to generate some MSIs not only prevented
detection of FireWire devices and SD cards (https://bugs.launchpad.net/bugs/862746),
it also caused PM suspend to fail (https://bugs.launchpad.net/bugs/862790).
-- 
Stefan Richter
-=====-==-== =-=- ----=
http://arcgraph.de/sr/



