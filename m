Message-ID: <41D09DF0.80500@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 module cannot be unloaded
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 27 15:43:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

at least with kernel 2.6.10 and the drivers rev 1241, "modprobe -r sbp2" 
very often hangs in D state (uninterruptible sleep). It basically always 
happens if there is or was one of the scsi high-level drivers bound to 
an SBP-2 unit (sd_mod, sr_mod, sg). Vice versa, scsi high-level drivers 
cannot be unload if they are/were bound to an SBP-2 unit.

Even if the kernel is configured without any scsi high-level drivers, it 
sometimes happens that "modprobe -r sbp2" hangs.

Maybe I find time to trace this down myself, but perhaps someone reading 
here knows where to look. Thanks,
-- 
Stefan Richter
-=====-=-=-- ==-- ===--
http://arcgraph.de/sr/



