Message-Id: <200403032004.i23K4CNI020094@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 12:18:06 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  2 Mar, I wrote:
>> On Tue, 2004-03-02 at 11:55, Stefan Richter wrote:
>>> Maybe the VT6306 r46 and the Linux driver don't agree on a certain
>>> sentence in the OHCI specification.
> "max_rec [...] IEEE 1394 bus management field. Hardware shall
> initialize max_rec to the maximum value supported by the
> implementation which shall be 512 or greater. Software may change
> max_rec, however this field shall be valid at any time the
> HCControl.linkEnable bit is set to 1."
> 
> The last sentence certainly refers to changes to the field by
> software. Though maybe the chip in question initializes the
> max_rec only after the link was enabled by register write. Sounds
> stupid, but who knows?

Also have a look at this discussion about the VIA VT6306 r46
from may 2003:
http://sourceforge.net/mailarchive/forum.php?thread_id=2079790&forum_id=5387
Begin quote:

 --- linux-2.4.20.SuSE/drivers/ieee1394/ohci1394.c.orig	2003-05-03
 06:13:27.000000000 +1200
 +++ linux-2.4.20.SuSE/drivers/ieee1394/ohci1394.c	2003-05-08
 12:00:36.000000000 +1200
 @@ -547,7 +547,10 @@
  	/* Now get our max packet size */
  	ohci->max_packet_size = 
  		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
 -
 +    /* VK: */
 +	if ( (ohci->max_packet_size) < 512 )
 +		ohci->max_packet_size = 512;
 +	
  	/* Don't accept phy packets into AR request context */ 
  	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
  
 May  8 12:42:35 hihi kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[12] 
 MMIO=[cfff6800-cfff6fff]  Max Packet=[512]
[...]
 May  8 12:43:20 hihi kernel: ieee1394: sbp2: Logged into SBP-2 device
 May  8 12:43:20 hihi kernel: ieee1394: sbp2: Node[00:1023]: Max speed
 [S400] - Max payload [2048]

End quote.
The last log line comes from sbp2_max_speed_and_size() and is the
result of reading from hi->host->csr.rom[2], or ->csr.max_rec as
it is called nowadays. Who might have upped max_rec in the CSR in
the meantime? The OHCI chip I guess.
-- 
Stefan Richter
-=====-=-=-- --== ---==
http://arcgraph.de/sr/




