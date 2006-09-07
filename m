Date: Fri, 8 Sep 2006 01:38:53 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/2] ieee1394: sbp2: switch flavor of MODE SENSE
Message-ID: <tkrat.9abbd263c892fb65@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@ubuntu.com>, linux-kernel <linux-kernel@vger.kernel.org>

It became apparent lately that MODE SENSE (6) is more palatable to some
SBP-2 devices and is more popular among other OSs than MODE SENSE (10).
The RBC spec disagrees with sbp2 too.

 - ieee1394: sbp2: don't prefer MODE SENSE 10
   (supercedes recent workaround for write protect bit of Initio firmware)
 - ieee1394: sbp2: enable auto spin-up for all SBP-2 devices
   (old patch, reposted in refreshed form to be reapplied smoothly without
   the Initio workaround underneath)
-- 
Stefan Richter
-=====-=-==- =--= -=---
http://arcgraph.de/sr/




