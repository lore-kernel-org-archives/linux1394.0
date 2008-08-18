Message-ID: <48AA0637.6070800@s5r6.in-berlin.de>
Date: Tue, 19 Aug 2008 01:31:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Agere FW323 + 6-port hubs: self ID reception problem
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list, FYI,

I have been noticing for some time now that FW323 (integrated link and 
PHY) and 6-port hubs (AFAIK all based on a certain TI PHY) show the 
following extremely awkward behaviour:  When something is plugged in 
into a bus consisting of FW323 and hub, suddenly all nodes except for 
the local node may vanish.

This happens with ohci1394 as well as firewire-ohci.  They receive a 
self-ID-complete event with only the local node's self ID in it.  To 
recover from this situation, it is necessary to plug the FW323 out and 
back in.  A bus reset from gscanbus for example is not sufficient; it 
will still only end in a seemingly proper self-ID-complete with only the 
local node's self ID.

I did a few tests with an affected PC (Mac mini) under OS X today and 
was not able to reproduce the issue.  Of course I didn't actually 
monitor self IDs under OS X.

Perhaps OS X has a workaround, or just a little bit more luck, or the 
PHY initialization code under OS X does something good to the FW323, or 
Heisenberg interfered with my OS X tests of today...

The 6-port PHY is known to cause trouble on other controllers too (less 
severe though, hence my patch "ieee1394: don't drop nodes during bus 
reset series" from Saturday), so it is not FW323's fault alone.
-- 
Stefan Richter
-=====-==--- =--- =--==
http://arcgraph.de/sr/



