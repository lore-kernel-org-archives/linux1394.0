Subject: Re: firewire with embedded linux on ARM
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <1103891268.3987.10.camel@localhost.localdomain>
References: <1102587554.28098.9.camel@localhost>
	 <29564.1102667153@www2.gmx.net>  <1102755956.8158.19.camel@localhost>
	 <1103891268.3987.10.camel@localhost.localdomain>
Message-Id: <1103893328.8246.39.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 05:03:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Leon Woestenberg <leonw@mailcan.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I have a ifdef'ed out the following functions in dma.c

dma_region_pagefault
dma_region_mmap

In the Config.in I simply dropped the CONFIG_PCI requirement (since
ohci1394 is pci dependent no the rest of 1394).

Other than that I'm using the default 2.4.24 kernel.

You can get the entire ipodlinux patch from the sourceforge website [1]
or you can browse the cvs [2].

 [1]
<http://sourceforge.net/project/showfiles.php?group_id=73079&package_id=73071&release_id=284596>
[2]
<http://cvs.sourceforge.net/viewcvs.py/ipodlinux/linux/drivers/ieee1394/>

cheers,
bern.

On Fri, 2004-12-24 at 13:27 +0100, Leon Woestenberg wrote:
> Bernard,
> 
> 
> On Sat, 2004-12-11 at 10:05, Bernard Leach wrote:
> > Hi Alex,
> > 
> > It is the TSB43AA82 and is connected to the PP5002 using memory mapped
> > IO plus some GPIO lines to handle control lines and the interrupt line.
> >
> You still use the dma.c file from ieee1394, I guess?
> 
> How did you work around the fact that it depends on PCI (pci dma
> functions), I assume you are working with noMMU and noPCI?
> 
> Regards,
> 
> Leon Woestenberg.





