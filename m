From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Source of PCILynx cardbus cards
Message-Id: <LCEIIHMNDMMNBIKJGOEKCEBODEAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <3DB8888A.6090303@goingware.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 11:10:06 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>, linux1394-devel@lists.sourceforge.net

Hi Mike,

>From the PCILynx Functional Spec (got it off the TI website):

PCILynx 1394 to PCI Bus Interface TSB12LV21BPGF Functional Specification

Appendix I Using SNOOP Mode

Set bit 6 SNOOP_ENABLE in the link control register @F04. This forces
allreceived data to DMA channel 0 and ACKs are inhibited.
Only DMA channel 0 should be programmed.
Set up the largest possible receive FIFO.
An extra quadlet is appended on the end of received packets. This quadlet
contains the received ACK (ls bits) or 0 for ISO or cycle_start packets.

After that, it's all software...

BTW, from an analyzer standpoint, in our lab we've used just about every one
there is.  The hands down favorite (right now) is the FireSpy.  Very nifty
piece of work.  It's only downside is that it uses USB to connect to the PC
;-).

Regards,

Matt

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Michael
D. Crawford
Sent: Thursday, October 24, 2002 5:56 PM
To: linux1394-devel@lists.sourceforge.net
Subject: Source of PCILynx cardbus cards


technowarehouse is apparently sitting on a bunch of Newer Technologies
FireWire
2 Go PCILynx cardbus cards:

http://www.technowarehousellc.com/brannewfir2g.html

When I started doing some firewire work for my client, WiebeTech, I asked
how I
could sniff the protocol.  James Wiebe told me that when he was CEO of Newer
Tech, they used to make cards that would do that, and he bought me a couple.

They're just $39.

Mike
--
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.



-------------------------------------------------------
This sf.net email is sponsored by: Influence the future
of Java(TM) technology. Join the Java Community
Process(SM) (JCP(SM)) program now.
http://ad.doubleclick.net/clk;4729346;7592162;s?http://www.sun.com/javavote
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




