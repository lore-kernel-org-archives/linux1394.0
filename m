From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 1001 - branches/config-rom-2.4 branches/linux-2.4 trunk
Message-ID: <20030711212354.GA439@phunnypharm.org>
References: <E19b4Us-0008Kc-Cc@bristol.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <E19b4Us-0008Kc-Cc@bristol.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 11 15:54:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kberg@linux1394.org
Cc: linux1394-devel@lists.sourceforge.net

>  	case OHCI_INIT_HAVE_IRQ:
> +		/* Clear interrupt registers */
> +		reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
> +		reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
> +		reg_write(ohci, OHCI1394_IsoXmitIntMaskClear, 0xffffffff);
> +		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 0xffffffff);
> +		reg_write(ohci, OHCI1394_IsoRecvIntMaskClear, 0xffffffff);
> +		reg_write(ohci, OHCI1394_IsoRecvIntEventClear, 0xffffffff);
> +
> +		/* Disable IRM Contender */
> +		set_phy_reg(ohci, 4, ~0xc0 & get_phy_reg(ohci, 4));
> +		
> +		/* Clear link control register */
> +		reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);
> +
> +		/* Let all other nodes know to ignore us */
> +		ohci_devctl(ohci->host, RESET_BUS, LONG_RESET_NO_FORCE_ROOT);
> +
>  		/* Soft reset before we start - this disables
>  		 * interrupts and clears linkEnable and LPS. */
>  		ohci_soft_reset(ohci);
> 

Maybe I'm being anal but I still don't understand why you are doing all
this disabling of interrupts when a soft reset of the controller is
supposed to do just that. Why not have:

	/* Disable IRM Contender */
	set_phy_reg(ohci, 4, ~0xc0 & get_phy_reg(ohci, 4));

	/* Disable IRM Contender */
	reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);

	/* Soft reset before we start - this disables
	 * interrupts and clears linkEnable and LPS. */
	ohci_soft_reset(ohci);

	/* Let all other nodes know to ignore us */
	ohci_devctl(ohci->host, RESET_BUS, LONG_RESET_NO_FORCE_ROOT);



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



