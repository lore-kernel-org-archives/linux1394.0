Message-ID: <451642C9.7020104@s5r6.in-berlin.de>
Date: Sun, 24 Sep 2006 10:33:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: steps to implement suspend/resume
References: <20060627200745.771284000@localhost>	<20060627201539.350588000@localhost>	<44A1AC3D.6080801@s5r6.in-berlin.de>	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<Pine.LNX.4.64.0609061417580.32750@ffii.org>
In-Reply-To: <Pine.LNX.4.64.0609061417580.32750@ffii.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> +	/* The following lines are copied from ohci1394_pci_probe(): */
...
> +	/* Now enable LPS, which we need in order to start accessing
> +	 * most of the registers.  In fact, on some cards (ALI M5251),
> +	 * accessing registers in the SClk domain without LPS enabled
> +	 * will lock up the machine.  Wait 50msec to make sure we have
> +	 * full link enabled.  */
> +	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_LPS);
> +
> +	/* Disable and clear interrupts */
> +	reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
> +	reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
> +
> +	mdelay(50);
> +
> +	ohci_initialize(ohci);
...

A side note about this mdelay from ohci1394_pci_probe:

I wonder if this is really an issue with some cards like stated in the
comment --- or rather a general issue with PCI write posting. reg_write
is a writel, and writels may be arbitrarily delayed (IOW posted) for
better system performance.

On the other hand, the first thing that ohci_initialize does (in the
current driver, maybe not when the mdelay was added; I will search the
SVN commits) is a reg_read at OHCI1394_BusOptions. I presume this is
located in the same MMIO area as OHCI1394_HCControlSet, therefore it
should flush the possible posted write to OHCI1394_HCControlSet.

IMO the right thing to do is either

	reg_read(ohci, OHCI1394_HCControlSet);
	mdelay(50);

which would be safer than the current code, or only

	reg_read(ohci, OHCI1394_HCControlSet);

alone which _may_ be more correct than the current code. I will look
into that later. It's not directly related to the suspend/resume
implementation.
-- 
Stefan Richter
-=====-=-==- =--= ==---
http://arcgraph.de/sr/



