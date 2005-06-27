From: Andrew Morton <akpm@osdl.org>
Subject: Re: 1394 nasties on pmac G5
Message-Id: <20050627231425.155ed149.akpm@osdl.org>
In-Reply-To: <20050624155310.GA10499@phunnypharm.org>
References: <20050623213756.67398328.akpm@osdl.org>
	<20050624155310.GA10499@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 27 23:17:22 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, linuxppc64-dev@lists.linuxppc.org

Ben Collins <bcollins@debian.org> wrote:
>
> Looks like a case where maybe some of our workarounds (byte swapping
> special cases for ppc) are either not enabled for g5 as it should be, or
> it is enabled when it shouldn't be.
> 
> Can you look in ohci1394, search for PCI_VENDOR_ID_APPLE, inside the block
> that should be getting used for big-endian. It does some byte-swap
> settings, specially for Uni North chipsets. Try force enabling or
> disabling that block (depending on whether that G5 matches the
> vendor/device combination in that block). See if that fixes things.
> 
> If it is matching the vendor/device id, but the work around isn't needed
> for G5, we need some way of detecting that, but the likely case is that
> there's a new vendor/device id in the G5 that needs this workaround
> aswell, in which case a patch adding those in the check would be
> appreciated.

It mysteriously went away, perhaps as a result of reerting another of the
break-everything patches from Greg's PCI tree.

I'm still seeing this though:

PCI: Enabling device: (0001:03:0e.0), cmd 2
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[80200000-802007ff]  Max Packet=[4096]
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>





