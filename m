From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.4.21-pre6 with Rev 893 hangs on load of ohci1394
Message-ID: <20030419231348.GB2528@phunnypharm.org>
References: <qwwfzoe13nf.fsf@decibel.fi.muni.cz>
Mime-Version: 1.0
In-Reply-To: <qwwfzoe13nf.fsf@decibel.fi.muni.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 16:26:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Konecny <pekon@informatics.muni.cz>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 20, 2003 at 01:14:12AM +0200, Petr Konecny wrote:
> Hi,
> 
> I compiled 2.4.21-pre6 with Rev 893 of ieee1394 configured as
> modules. After the first hang I recompiled with verbose messages and got
> this:
> 
> $Rev: 866 $ Ben Collins <bcollins@debian.org>
>  Remapped memory spaces reg 0xf8ca4000
>  Soft reset finished
>  Iso contexts reg: 000000a8 implemented: 000000ff
>  8 iso receive contexts available
>  Iso contexts reg: 00000098 implemented: 000000ff
>  8 iso transmit contexts available
>  GUID: 00110600:000085b1
>  Receive DMA ctx=0 initialized
>  Receive DMA ctx=0 initialized
>  Transmit DMA ctx=0 initialized
>  Transmit DMA ctx=1 initialized
>  OHCI-1394 1.0 (PCI): IRQ=[17]  MMIO=[ea800000-ea8007ff]  Max Packet=[2048]
>  request csr_rom address: f6fe1000
> 
> At this point the system is dead, no pings, no SysRQ.
> 
> It happens when I insmod ohci1394 after a successful insmod of ieee1394.
> The system is Dual Athlon MP 1800+ with A7M-266D motherboard, of course
> the kernel is compiled as SMP. The firewire card is D-Link DFW-500 and
> lspci -vv outputs:

What happens when you compile is MP? Could you try that please?

> I was able to run an older Rev with pre6. Although I forgot which one.
> It would be cool if there was some way to tell an exact Rev from binary
> modules.

strings /lib/modules/.../ohci1394.o | grep Rev

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



