Message-Id: <200403110025.i2B0P1e5018941@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: SB Audigy mp3 OK under 2.6
In-Reply-To: <404FA990.2030005@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 16:44:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net

On 10 Mar, Mark Knecht wrote:
> FYI - I think I found a way to load the OHCI driver for just the ADS 
> card and not load it for the Sound Blaster.
> 
> /lib/modules/2.6.3-gentoo-r1/modules.pcimap
> 
> appears to communicate to Linux what PCI devices map to what drivers. 
[...]
> My suspicion is that I Can put 104c in the vendor ID column and it would 
> map to only TI, and if I put the right device ID in it will map only to 
> this TI chip.
> 
> I need to get the right Device number from the chip. I can do that by 
> rebooting, or maybe using pcitweak or something.

lspci -n or lspci -vn should show the numbers.
-- 
Stefan Richter
-=====-=-=-- --== -=-==
http://arcgraph.de/sr/




