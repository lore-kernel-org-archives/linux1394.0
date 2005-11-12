From: Ben Collins <bcollins@debian.org>
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
Message-ID: <20051112180604.GB29538@swissdisk.com>
References: <20050413230113.GE1111@conscoop.ottawa.on.ca> <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com> <20050413233220.GG1111@conscoop.ottawa.on.ca> <7D60910E-9D0B-4253-A4DE-3B9B3ECD5D8C@mac.com> <20050414151128.GI1111@conscoop.ottawa.on.ca> <4375B81A.5050506@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4375B81A.5050506@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 11:15:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@modernduck.com>, Bernard Leach <leachbj@bouncycastle.org>, Niels <noggin@mac.com>

> >If this works well, I'd even consider disabling physical DMA by default
> >in ohci1394 so that users who need the speed boost and are aware of
> >the security implications can enable it.
> 
> I am opposed to that. IMO the default "for home and office use" should 
> be phys DMA enabled, while we educate users/ admins to use ohci1394's 
> option to disable phys_dma if they are concerned that a FireWire node 
> with untrusted software might get connected to their host computer.
> 
> We could also look into per-node phys DMA filtering according to the 
> OHCI spec. But I am afraid that would be awkward and possibly still not 
> really secure.

There's another reason for not enabling this by default, or even compiling
it in by default. The reason being that virt_to_bus and bus_to_virt are
not available on any 64-bit architectures, and only legacy 32-bit hardware
has it (x86, ppc, sparc32).

Before it can be enabled by default, it must be converted to use
dma_addr_t and accompanying functions (pci_dma_*) like the rest of the
subsystem. I did the original conversion, so I can answer questions. Only
reason I didn't do the phys-dma part was because it wasn't required, and
it also wasn't easily converted.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



