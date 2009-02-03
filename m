Message-ID: <4987898E.6060307@s5r6.in-berlin.de>
Date: Tue, 03 Feb 2009 01:02:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: OHCI host chip for ARM non-PCI embedded systems
References: <86A9863E893E7F6BC10CA6EE@[10.170.7.6]>
	<3C3F98A451730CECC937A26F@[10.170.7.6]>
In-Reply-To: <3C3F98A451730CECC937A26F@[10.170.7.6]>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> After doing a bit more research, it looks like the 2.6 stack only has 
> drivers for PCI-based chips. So I'm left with deciding between porting a 
> 2.4 driver for the GP2Lynx to 2.6,

Porting the gp2lynx driver for TSB12LV32 to 2.6 shouldn't be too hard;
luckily it even implements the rawiso interface instead of the
1st-generation isochronous interface of the ieee1394 core driver.

TSB12LV32's 8 or 16 bit host bus interface without DMA capabilities
sound limiting though.  There is TSB12LV01B with a 32 bit host bus
interface but I have no idea what effort it would take to write a driver
for it.

> or figuring out how to glue a PCI bus to 
> an ARM system. Or perhaps going to a completely different SBC that has PCI 
> support.

Bluewater Systems had an ARM based development board with PCI but they
discontinued that.

If it doesn't have to be ARM:  There are numerous x86 based and PPC
based PC/104+ or PCI-104 boards out there, and you can get 1394a and
1394b boards in PC/104+ or PCI-104 formfactor.
-- 
Stefan Richter
-=====-==--= --=- ---==
http://arcgraph.de/sr/



