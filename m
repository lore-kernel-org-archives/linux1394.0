Message-ID: <43E6624A.1070005@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 fails if physical DMA disabled and payload >= page size
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 12:43:00 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

if ohci1394 is loaded with the parameter phys_dma=0, sbp2 needs to 
respond to targets' read and write requests by its respective ARM 
handler. If there is an 1394b S800 host and 1394b S800 target, the 
maximum payload of write requests or read responses is usually 4096 
which, depending on the platform, may reach PAGE_SIZE.

Ohci1394 cannot handle split packet buffers for AR and AT which exceed 
PAGE_SIZE, therefore any requests from SBP-2 targets which utilize 
S800's maximum payload cannot be handled by the AR and AT request units. 
As a result, "Split packet size exceeded: dma prg stopped" is logged 
when the first SCSI read or write command after login and inquiry is 
sent, the SCSI commands fail and the SCSI device is put offline.

Eth1394 is affected by the same problem AFAIU but has a workaround for that.

Is there a way to implement split buffers > PAGE_SIZE for ohci1394's AR 
and AT request contexts?
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



