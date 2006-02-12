From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Broken ISO receive on a VIA-based CardBus adaptor
Message-ID: <20060213050556.GI3072@conscoop.ottawa.on.ca>
References: <20060213040813.GF3072@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20060213040813.GF3072@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 12 21:06:59 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sun, Feb 12, 2006 at 11:08:13PM -0500, Jody McIntyre wrote:
> I just bought a new CardBus adaptor for my laptop, based on a VIA
> chipset.  Unfortunately, ISO receive does not work.  My userland program
> (using the legacy API) doesn't ever see any input.  The program works
> fine on other machines.  ISO send works fine.

Forgot to add: I have entries like:
ohci1394: fw-host0: IntEvent: 00000080
in my logs, so the OHCI1394_isochRx interrupt is being received.

Cheers,
Jody

> 
> I'll continue debugging this but has anyone seen this before?  Any
> ideas?
> 
> Cheers,
> Jody
> 
> dmesg:
> 
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[5] MMIO=[c4000000-c40007ff]  Max Packet=[1024]  IR/IT contexts=[4/8]
> 
> lspci -vvv:
> 
> 0000:07:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46) (prog-if 10 [OHCI])
>         Subsystem: VIA Technologies, Inc. IEEE 1394 Host Controller
>         Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping+ SERR- FastB2B-
>         Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
>         Latency: 64 (8000ns max)
>         Interrupt: pin A routed to IRQ 5
>         Region 0: Memory at c4000000 (32-bit, non-prefetchable) [size=2K]
>         Region 1: I/O ports at 4800 [size=128]
>         Region 2: Memory at c4000800 (32-bit, non-prefetchable) [size=256]
>         Capabilities: <available only to root>
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



