Date: Mon, 02 Feb 2009 16:44:08 -0800
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Re: OHCI host chip for ARM non-PCI embedded systems
Message-ID: <63860808892CA2A69A55DB53@[10.170.7.6]>
In-Reply-To: <4987898E.6060307@s5r6.in-berlin.de>
References: <86A9863E893E7F6BC10CA6EE@[10.170.7.6]>
	<3C3F98A451730CECC937A26F@[10.170.7.6]>
	<4987898E.6060307@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--On Tuesday, February 03, 2009 1:02 AM +0100 Stefan Richter 
<stefanr@s5r6.in-berlin.de> wrote:

> If it doesn't have to be ARM:  There are numerous x86 based and PPC
> based PC/104+ or PCI-104 boards out there, and you can get 1394a and
> 1394b boards in PC/104+ or PCI-104 formfactor.

No, doesn't have to be ARM. I'm mostly going for small form factor and 
diskless, and Linux, of course. PC/104 is kind of the upper limit on my 
size requirement, and the ARM boards just seemed to be smaller and lower 
cost than x86 ones. (The application is somewhat cost-sensitive.)

For the Firewire, I need S100 CAT 5 due to the peripherals that I'll be 
controlling. But I have the circuitry for the PHY and isolator tested in 
another project, so I figure I can roll my own daughtercard with a link 
chip known to work with Linux.

Anyone have experience with the Eurotech ISIS PC/104+ board? It's based on 
the Intel Atom. I haven't seen a price on it, though.



