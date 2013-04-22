Date: Mon, 22 Apr 2013 15:38:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Kernel 3.8.8: "firewire_ohci XXXX:XX:XX.X: failed to read phy reg"
Message-ID: <20130422153841.2ba4f1dd@stein>
In-Reply-To: <20130422121639.GA16496@geggus.net>
References: <20130422121639.GA16496@geggus.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sven Geggus <sven@gegg.us>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 22 Sven Geggus wrote:
> I have a problem with one specific host here. Firewire is not working, while
> it works well on another machine with the same Hardware.
> 
> Here is what I get:
> 
> [    2.653209] firewire_ohci 0000:05:00.0: failed to read phy reg
> [    2.653507] firewire_ohci: probe of 0000:05:00.0 failed with error -16
> [    3.508376] firewire_ohci 0000:05:01.0: failed to read phy reg
> [    3.508663] firewire_ohci: probe of 0000:05:01.0 failed with error -16
> 
> As the mainboard is very new one (ASUS P8Z77-V LK) so this might well also
> be a BIOS and/or or PCI-Bus Problem because I get the problem on two
> different cards.
> 
> Here is what "lspci -v" shows:
> 
> 05:00.0 FireWire (IEEE 1394): Texas Instruments TSB43AB23 IEEE-1394a-2000 Controller (PHY/Link) (prog-if 10 [OHCI])
> 	Flags: medium devsel, IRQ 17
> 	Memory at f7215000 (32-bit, non-prefetchable) [size=2K]
> 	Memory at f7200000 (32-bit, non-prefetchable) [size=16K]
> 	Capabilities: [44] Power Management version 2
> 
> 05:01.0 FireWire (IEEE 1394): LSI Corporation FW322/323 [TrueFire] 1394a Controller (rev 61) (prog-if 10 [OHCI])
> 	Subsystem: Avance Logic Inc. [ALI] Device 0034
> 	Flags: medium devsel, IRQ 18
> 	Memory at f7204000 (32-bit, non-prefetchable) [size=4K]
> 	Capabilities: [44] Power Management version 2
> 
> I already tried to apply the patches Peter Hurley posted on linux-kernel
> last month and also tried to modprobe firewire_ohci with debug=-1. The
> latter did not show me more Information than the normal modprobe.
> 
> Any hint howto further debug this?

It is very strange that this TI link & phy and this LSI link & phy would
behave in this way.  According to their PCI bus numbers, they apparently
sit behind the same PCIe--PCI bridge.  Maybe this bridge is malfunctioning
in some way, but I wouldn't know how to find out more about that.
-- 
Stefan Richter
-=====-===-= -=-- =-==-
http://arcgraph.de/sr/



