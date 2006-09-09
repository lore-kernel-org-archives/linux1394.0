Message-ID: <4502A8E8.4010000@s5r6.in-berlin.de>
Date: Sat, 09 Sep 2006 13:43:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: steps to implement suspend/resume
References: <20060627200745.771284000@localhost>	<20060627201539.350588000@localhost>	<44A1AC3D.6080801@s5r6.in-berlin.de>	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<Pine.LNX.4.64.0609061417580.32750@ffii.org>
In-Reply-To: <Pine.LNX.4.64.0609061417580.32750@ffii.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bk@fsfe.org>
Cc: linux1394-devel@lists.sourceforge.net

Bernhard Kaindl wrote on 2006-09-06:
> I did a quick shot on what I described and the appended patch
> does the first thing needed for working suspend/resume
> in ohci1394 which is HW de- and re-initialisation.
[...]

Could you resend the patch with a reduced patch description? I would
then pass it upstream for broader visibility in -mm, along with the two
"baby steps" patches I posted earlier. You don't need to rediff your
patch against them; I can do that.

Also consider the following comments and update your patch as far as
they make sense to you.

>  static int ohci1394_pci_resume (struct pci_dev *pdev)
>  {
> +	struct ti_ohci *ohci;
> +	
>  #ifdef CONFIG_PPC_PMAC
>  	if (machine_is(powermac)) {
>  		struct device_node *of_node;
> @@ -3541,12 +3545,41 @@
>  
>  	pci_enable_device(pdev);
>  
> +	ohci = pci_get_drvdata(pdev);
> +	if (!ohci)
> +		return -1; // or which exit status to use?

-ENXIO seems to fit best.

> +
> +	PRINT(KERN_DEBUG, "resume called");
> +

All the following comments could be collapsed to something like "See
ohci1394_pci_probe for comments on the setup sequence." It is OK to copy
those few function calls, but to copy also the comments introduces too
much redundancy:

> +	/* The following lines are copied from ohci1394_pci_probe(): */
> +
> +	/* Start off with a soft reset, to clear everything to a sane
> +	 * state. */
> +	ohci_soft_reset(ohci);
> +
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
> +

Do you want to add the bus reset here as a temporary measure? I leave
the decision to your judgement. It may be advisable since other testers
may not get much out of the patch without the reset, as far as I
understand your other posting. If you add the reset, also add a TODO
comment that this functionality has to go into the 1394 core.

I think what we really need is a sibling to hpsb_add_host(), to be
implemented as a new exported function in hosts.[ch]. (The easiest part
is to find a name for it: hpsb_resume_host().) This may also require
additions in highlevel.[ch]. But lets take one step after another.

>  	return 0;
>  }
>  
>  
>  static int ohci1394_pci_suspend (struct pci_dev *pdev, pm_message_t state)
>  {
> +	struct ti_ohci *ohci;
> +
>  #ifdef CONFIG_PPC_PMAC
>  	if (machine_is(powermac)) {
>  		struct device_node *of_node;
> @@ -3558,6 +3591,44 @@
>  	}
>  #endif

The PMac stuff has to come last, as we have learned now. But you can
leave this to me when I merge your patch with the other two.

>  
> +	ohci = pci_get_drvdata(pdev);
> +	if (!ohci)
> +		return -1; // Not sure if this is the correct return code

Apparently -ENXIO.

> +
> +	PRINT(KERN_DEBUG, "suspend called");
> +
> +	/* clear the async DMA contexts and stop using the controller: */
> +	hpsb_bus_reset(ohci->host);

So far we called this only from the interrupt handler. Which context
does the suspend hook run in? If this context can sleep, some
assumptions in hpsb_bus_reset() may be unfulfilled. If we can't answer
this right now, add a comment.

> +
> +	/* The following calls are from ohci1394_pci_remove(): */

Same remark as to ohci1394_pci_resume() applies.

> +
> +	/* Clear out BUS Options */
> +	reg_write(ohci, OHCI1394_ConfigROMhdr, 0);
> +	reg_write(ohci, OHCI1394_BusOptions,
> +		  (reg_read(ohci, OHCI1394_BusOptions) & 0x0000f007) |
> +		  0x00ff0000);
> +
> +	/* Clear interrupt registers */
> +	reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
> +	reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
> +	reg_write(ohci, OHCI1394_IsoXmitIntMaskClear, 0xffffffff);
> +	reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 0xffffffff);
> +	reg_write(ohci, OHCI1394_IsoRecvIntMaskClear, 0xffffffff);
> +	reg_write(ohci, OHCI1394_IsoRecvIntEventClear, 0xffffffff);
> +
> +	/* Disable IRM Contender */
> +	set_phy_reg(ohci, 4, ~0xc0 & get_phy_reg(ohci, 4));
> +
> +	/* Clear link control register */
> +	reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);
> +
> +	/* Let all other nodes know to ignore us */
> +	ohci_devctl(ohci->host, RESET_BUS, LONG_RESET_NO_FORCE_ROOT);
> +
> +	/* This stops all DMA contexts, disables interrupts,
> +	 * and clears linkEnable and LPS: */
> +	ohci_soft_reset(ohci);
> +
>  	return 0;
>  }
>  
> 

A final question: Do the suspend and resume sequences get and set the
ohci->init_state too? Or is the state guaranteed to be OHCI_INIT_DONE
when the PCI core calls the suspend hook _and_ is the resume hook
guaranteed to succeed with all steps towards OHCI_INIT_DONE state again?

Many thanks,
-- 
Stefan Richter
-=====-=-==- =--= -=--=
http://arcgraph.de/sr/



