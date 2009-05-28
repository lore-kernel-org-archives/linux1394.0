Message-ID: <20090528041345.19710.qmail@stuge.se>
Date: Thu, 28 May 2009 06:13:45 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: firewire_ohci: Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <DEF08414E46E2242AD5261EC4030D11612A22225DC@SINTEFEXMBX01.sintef.no>
MIME-Version: 1.0
In-Reply-To: <DEF08414E46E2242AD5261EC4030D11612A22225DC@SINTEFEXMBX01.sintef.no>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Torgrim Gjelsvik wrote:
> May 27 02:09:07 localhost kernel: firewire_ohci 0000:01:04.0: PCI INT A -> GSI 16 (level, low) -> IRQ 16

Is this correct?


> There is every chance that there is a hardware or configuration error....
> Can anyone share some light on what accesses are going wrong?
> Could the trouble lie within shared interrupts?

Maybe so. In that case, can you tell us more about the firmware, the
interrupt routing and your carrier board design wrt. PCI interrupts?

I am also involved in coreboot (open source BIOS replacement) and we
see lots of problems whenever interrupts are not set up right.


//Peter



