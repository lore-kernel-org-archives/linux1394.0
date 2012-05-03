Message-ID: <4FA28287.3000907@ladisch.de>
Date: Thu, 03 May 2012 15:05:11 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [FFADO-user] new laptop,bad FW chip (O2Micro)
References: <alpine.DEB.2.00.1205022329070.3194@macduff.aapsc.com>
In-Reply-To: <alpine.DEB.2.00.1205022329070.3194@macduff.aapsc.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Rick Green <rtg@aapsc.com>
Cc: linux1394-devel@lists.sf.net, ffado-user <ffado-user@lists.sourceforge.net>

Rick Green wrote:
> I've been having trouble with my old eMachines, that I seem to have
> concluded is a worn 4-pin ieee1394 connector, and not the software bugs as
> I have long suspected.

Please not that FireWire connectors are designed so that the cables
wear out first.  Did you try another cable?

> So yesterday I picked up a used Dell Vostro 1710 which is equipped with
> an 02Micro combined FW/SDRAM/MMC interface chip.  [...] dmesg reported
> discovering the device, but when I tried to start jackd, it started
> throwing errors.
> A first attempt to plug in a firewire external DVD burner failed, with a
> continuation of the same 'DMA context still active' messages that had
> started when I attempted to start jack.

It would be nice to see these messages.

A user on linux1394-devel reports that his O2 Micro controller doesn't
detect his HD unless it is already plugged in when the driver is loaded
(i.e., when the computer is booted).

> ...so I resorted to a reboot.  Here's a dmesg extract with interspersed
> comments on my trials:
>
> $ dmesg | grep firewire

Please use "grep -C3" to show surrounding lines.

> firewire_core: created device fw0: GUID 00000010a000b000, S400

This is the controller.

> firewire_core: created device fw1: GUID 0010100345002d61, S400

001010 is Initio.

>   	I open a file manager window, forcing the DVD to be mounted:
>
> firewire_ohci: isochronous cycle too long

In theory, "isochronous cycle too long" means that some broken device is
sending data at a time when it must not.  In practice, the controller
probably has detected this errorneously.

>  	I browse the DVD for a minute, then close and eject it.  I unplug
> the DVD drive, and plug in my interface:
>
> firewire_ohci: isochronous cycle inconsistent

This is OK when a new device is plugged in.

> firewire_core: created device fw1: GUID 00130e0100031242, S400

00130e is Focusrite.

>  	I attempt to start jack with the firewire driver:
>
> firewire_ohci: isochronous cycle inconsistent
> firewire_core: created device fw1: GUID 00130e0100031242, S400
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5

Bus resets shouldn't happend during normal operation.
It's possible that these are caused by a flaky cable.


Regards,
Clemens

