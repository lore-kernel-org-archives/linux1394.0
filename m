From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <20030626142853.GO8208@phunnypharm.org>
Subject: Re: BUG (with fix) in ieee1394/ohci1394.c ? (iso related)
Message-ID: <17708.1056694548@www6.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 23:16:12 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> > I think the line should be replaced with something like this, at least 
> > this gives results I would have expected:  
>  
> You think, or you tested your theory? Did you notice problems with the 
> current code, or is this just guessing from looking at it? 
 
I tested it, block_irq_interval before the change was always set to 1, with
the 
change it is set to the value I would expect.  
Without the patch when _raw1394_iso_recv_packets(raw1394handle_t); was 
called it was called for almost every single packet at the beginning of 
receiving, later (I guess the box is a little slow, 450 MHz) 
_raw1394_iso_recv_packets() has a lot more packets to handle at once. I'm
not 
sure I understand this effect correctly, I think for every dma packet an irq
is 
generated, but the box ain't fast enough to handle each one of them in time
so 
when my app handles the next event, already several more iso packets were 
received (and irqs generated) and it handles all of them at once. 
 
With the patch _raw1394_iso_recv() has always a bigger number of blocks to 
handle. If I set irq_interval to 100 usually around 140. Still the iso
packets 
accumulate so that I get more than the number given in the interval. 
 
Some more thoughts on this: at the end of _raw1304_iso_recv() all packets
are 
released at once (ioctl(RAW1394_IOC_ISO_RECV_RELEASE_PACKETS);) 
It happened here that one call to _raw1394_iso_recv() had to handle approx. 
1400 packets, whereas I had only 2000 buffers allocated, i.e. only 600 were 
still free. 
This means, these 600 packets have to be enough for the time while my app 
handles all these 1400 packets. I changed it a bit so that not all packets
are 
released at once, but blocks of 100 packets are released. I hoped I would
get 
less dropped packets (since some buffers are faster again available) but I 
couldn't verify my expectations. Any comments to this ? 
 
Another small difference I noticed: hpsb_iso_common_init() sets irq_interval
to 
buf_packets/2 (if called with -1), ohci_iso_recv_init() checks that 
block_irq_interval is at most nblocks/4. Maybe hpsb_iso_common_init() should

also use buf_packets/4 for consitency ? 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




