Message-ID: <4454D820.3030108@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [PATCH 0/5 take_3] ieee1394, ohci1394, sbp2: properties of address
 ranges
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de> <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
In-Reply-To: <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 30 08:34:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Olaf Hering <olh@suse.de>, linux1394-devel@lists.sourceforge.net

So, here is the 3rd try.

The difference to the 2nd attempt is that I am dropping the patches 
"sbp2: automatically handle absence of physical dma" and "sbp2: clean up 
defconfigs" for now. Both patches deal with the replacement of 
CONFIG_IEEE1394_SBP2_PHYS_DMA by a run-time detection whether phys DMA 
is available. The code which is activated by that config option is, as 
Olaf pointed out, broken on some architectures. I currently believe that 
a fix of that code requires considerable rewriting of sbp2 in several 
places. Therefore I leave that code wrapped into the config option and 
defer the fix until some time later.

The patchset requires the stand-alone patch ''ohci1394, sbp2: fix
"scsi_add_device failed" with PL-3507 based devices'' as posted on April 
23: http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579416916386

The patchset now consists of:

[1/5] ieee1394: extend lowlevel API for address range properties
ex 1/7, as posted on April 15 and April 23
http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579553418790

[2/5] ohci1394: set address range properties
ex 2/7, as posted on April 23
http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579571006442

[3/5] ohci1394: make phys_dma parameter read-only
ex 3/7, as posted on April 15 and April 23
http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579576805043

[4/5] sbp2: sbp2 remove ohci1394 specific constant
ex 4/7, as posted on April 23
http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579594921811

[5/5] sbp2: fix S800 transfers if phys_dma is off
ex 7/7, as posted on April 15 and April 23
http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579637111582

  drivers/ieee1394/highlevel.c |    4 +++-
  drivers/ieee1394/hosts.h     |    2 ++
  drivers/ieee1394/ohci1394.c  |   13 +++++++++++--
  drivers/ieee1394/ohci1394.h  |   10 ++++++++++
  drivers/ieee1394/sbp2.c      |   20 +++++++++++++++-----
  5 files changed, 41 insertions(+), 8 deletions(-)

Unless somebody requests it, I am not posting these patches again. 
Please refer to the list archive.
-- 
Stefan Richter
-=====-=-==- -=-- ====-
http://arcgraph.de/sr/



