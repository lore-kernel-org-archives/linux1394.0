Message-ID: <46C6A213F79E1D4DA73AB018C2CF615813D265@deatcsstrmsx03.wins.fb.sony.de>
From: "Tiedemann, Stephen" <tiedemann@sony.de>
Subject: failed selfid check in ieee1394_core will only trigger recovery 2
	0 times from driver start
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 13:32:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi all,

the hpsb_selfid_complete() logic in ieee1394_core.c tries to recover from a
failed 
selfid check by issuing a new bus reset. The number of resets is limited to
20 but 
currently this limit applies to the lifetime of the driver as the counter
host->reset_retries
gets never reset to zero. In earlier code the value was reset within
function 
hpsb_check_cycle_master() but this was removed in version 893 with a patch
from
Steve Kinneberg to support sending PHY config packets.

The problem surfaced while testing a network of 7-8 nodes where 5 nodes have

1394-1995 hardware that is likely to create more then one bus reset if
(dis)connected.
The OHCI chip of my node then seems to gather the selfid packets
incorrectly.

Apart from that the 1394 stuff works stable - great work!

Stephen



