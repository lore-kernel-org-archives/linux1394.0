From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: BUG (with fix) in ieee1394/ohci1394.c ? (iso related)
Message-ID: <28386.1056625076@www65.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 03:59:03 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
in file ieee1394/ohci.c int ohci_iso_recv_init(struct hpsb_iso *iso)
contains the following lines: 
 
   if(recv->dma_mode == BUFFER_FILL_MODE) { 
   ... 
      /* iso->irq_interval is in packets - translate that to blocks */ 
      /* (err, sort of... 1 is always the safest value) */ 
      recv->block_irq_interval=iso->irq_interval/recv->nblocks; 
      if(recv->block_irq_interval*4 > recv->nblocks) 
         recv->block_irq_interval = recv->nblocks/4; 
      if(recv->block_irq_interval < 1) 
         recv->block_irq_interval = 1; 
 
If I call raw1394_iso_recv_init() with irq_interval!=1 the code will enter
this block. 
If I set irq_interval=-1, it will be adjusted to iso->buf_packets/2 by
libraw1394. 
So if we get here, buf_packets might be 1000, and irq_interval might be 100
or 500 or something. 
AFAIK one iso packet has a max size of 4096 bytes (at 400 Mbit/s) and
PAGESIZE is usually also 4096 
bytes. So this formula should always produce a resulting
block_irq_interval==0. 
This is caught by the second if-statement and adjusted to 1. 
To get a result> 1 the number of blocks would have to be smaller than the
irq_interval, I don't think this 
makes sense. 
 
I think the line should be replaced with something like this, at least this
gives results I would have expected: 
  
recv->block_irq_interval=iso->irq_interval*((recv->nblocks+1)/iso->buf_packets); 
 
Please correct me if I'm wrong or consider applying it. 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




