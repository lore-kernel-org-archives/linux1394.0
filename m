Date: Tue, 28 Sep 2010 23:06:23 +1000 (EST)
From: <vmcintyr@atnf.csiro.au>
Sender: <Vince.McIntyre@atnf.csiro.au>
Subject: new quirks for [1106:3044]
Message-ID: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
I'm sending this as instructed by
http://user.in-berlin.de/~s5r6/linux1394/utils/test_cycle_time_v20100125.c


# lspci -knn -s 04:00.0
04:00.0 FireWire (IEEE 1394) [0c00]: VIA Technologies, Inc. VT6306/7/8 [Fire II(M)] IEEE 1394 OHCI Controller [1106:3044] (rev 46)
        Kernel driver in use: firewire_ohci
        Kernel modules: firewire-ohci, ohci1394


# test_cycle_time_v20100125 |tail
--------------------------------------------------------

004063 VIA TECHNOLOGIES, INC.

33231 cycleOffset backwards out of 20357581 samples (1.63e-03)
0 cycleCount backwards (0.00e+00)
0 cycleSeconds backwards (0.00e+00)

System details:

# uname -a
Linux ubuntu 2.6.32-25-generic #44-Ubuntu SMP Fri Sep 17 20:26:08 UTC 2010
i686 GNU/Linux

# modinfo firewire_ohci
filename:       /lib/modules/2.6.32-25-generic/kernel/drivers/firewire/firewire-ohci.ko
license:        GPL
description:    Driver for PCI OHCI IEEE1394 controllers
author:         Kristian Hoegsberg <krh@bitplanet.net>
srcversion:     4ADC1E6C74210B14A39F202
alias:          pci:v*d*sv*sd*bc0Csc00i10*
depends:        firewire-core
vermagic:       2.6.32-25-generic SMP mod_unload modversions 586
parm:           debug:Verbose logging (default = 0, AT/AR events = 1,
self-IDs = 2, IRQs = 4, busReset events = 8, or a combination, or all =
-1) (int)

# modinfo ohci1394
filename:       /lib/modules/2.6.32-25-generic/kernel/drivers/ieee1394/ohci1394.ko
license:        GPL
description:    Driver for PCI OHCI IEEE-1394 controllers
author:         Sebastien Rougeaux <sebastien.rougeaux@anu.edu.au>
srcversion:     53E4506D9E764E5FFCD056C
alias:          pci:v*d*sv*sd*bc0Csc00i10*
depends:        ieee1394
vermagic:       2.6.32-25-generic SMP mod_unload modversions 586
parm:           phys_dma:Enable physical DMA (default = 1). (int)


Please let me know if you need more information.

Kind regards
Vince





