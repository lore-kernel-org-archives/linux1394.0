From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: isochronous tranmission and bus reset
MIME-Version: 1.0
Message-Id: <200311251052.05756.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 25 01:53:02 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi
Is there any need of do anything if a Bus Reset occures while a few 
isochronous packets will be sent. My Problem is that my PC freezes when a bus 
reset occures while i'm doing isochronous transmission. Is that freeze caused 
by the bus reset or is the configuration of my pc wrong? I use the latest 
ieee1394 driver with kernel 2.4.22.
By the way what is the difference between raw1394_start_iso_write, 
raw1394_iso_write and the use of a handler in conjunction with 
raw1394_iso_xmit_init an raw1394_iso_xmit_start. I#m very confused about 
those multiple various options to generate a transmission. Which is the best?

Thanks in advance
Alois




