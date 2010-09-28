Message-ID: <4CA250EC.7090403@s5r6.in-berlin.de>
Date: Tue, 28 Sep 2010 22:32:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: new quirks for [1106:3044]
References: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
In-Reply-To: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: vmcintyr@atnf.csiro.au
Cc: linux1394-devel@lists.sourceforge.net

vmcintyr@atnf.csiro.au wrote:
> Hi,
> I'm sending this as instructed by
> http://user.in-berlin.de/~s5r6/linux1394/utils/test_cycle_time_v20100125.c

The comment there says "The firewire-ohci driver contains a workaround for
unreliable isochronous cycle timer hardware...", but it glosses over the minor
fact that only somewhat recent versions of the driver have it (2.6.34 and later).

> # lspci -knn -s 04:00.0
> 04:00.0 FireWire (IEEE 1394) [0c00]: VIA Technologies, Inc. VT6306/7/8 [Fire II(M)] IEEE 1394 OHCI Controller [1106:3044] (rev 46)
>         Kernel driver in use: firewire_ohci
>         Kernel modules: firewire-ohci, ohci1394
> 
> 
> # test_cycle_time_v20100125 |tail
> --------------------------------------------------------
> 
> 004063 VIA TECHNOLOGIES, INC.
> 
> 33231 cycleOffset backwards out of 20357581 samples (1.63e-03)
> 0 cycleCount backwards (0.00e+00)
> 0 cycleSeconds backwards (0.00e+00)
> 
> System details:
> 
> # uname -a
> Linux ubuntu 2.6.32-25-generic #44-Ubuntu SMP Fri Sep 17 20:26:08 UTC 2010
> i686 GNU/Linux

Right, this is quite expected.  The cycle timer workaround was enabled for all
VIA controllers (PCI vendor ID 0x1106) in kernel 2.6.34.  Beginning with that
version, the kernel log should contain an initialization message like

	firewire_ohci: Added fw-ohci device 0000:0d:00.0, OHCI v1.0,
	4 IR + 8 IT contexts, quirks 0x1

(quirks 0x1 is the cycle timer quirk) and test_cycle_time should show 0
cycleOffset backwards then.

Thanks for the notification though.
-- 
Stefan Richter
-=====-==-=- =--= ===--
http://arcgraph.de/sr/



