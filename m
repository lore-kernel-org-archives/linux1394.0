Message-ID: <52FD3901.7050708@hurleysoftware.com>
Date: Thu, 13 Feb 2014 16:28:33 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
References: <20140131183504.GC3312@redhat.com>
In-Reply-To: <20140131183504.GC3312@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>, linux1394-devel@lists.sourceforge.net

On 01/31/2014 01:35 PM, Jay Fenlason wrote:
> on a machine here with a LSI FW322/323 chip, firewire_ohci sometimes (~20% of
> the time or so) fails to probe successfully because it fails to read phy reg 4.
> Apparently, when there are no devices attached to the FireWire bus, the phy
> someties "forgets" read requests, so it never responds.  You can tell that this
> has happened because the register number region reads back as 0, rather than
> containing the number of the register you tried to read.  This patch makes
> read_phy_reg() more robust in the face of unreliable hardware.

This is an interesting failure because, for the FW323 probe, the attempt to
read phy reg 4 is the first attempt on any PHY register.

If you wouldn't mind, I'd be interested to know the outcome of three experiments
with this particular device:

1) With firewire-phy-command tool, get the phy compliant register from page 1:
      firewire-phy-command read /dev/fw0 1 0 8

    Also, the results of lsfirewirephy.
      Reg 8 on page 1 indicates if the FW323 is 1394a/b compliant (value == 1 is 1394a
                                                                            2 is 1394b).
    FWIW, my lsfirewirephy output is:
       bus 0, node 0: 00053d:06430b  Agere Systems (unknown)
       bus 1, node 0: 080028:424499  Texas Instruments TSB43AB22(A)
       bus 1, node 1: 00601d:032370  Lucent Technologies (unknown)
         Please check this web page for updated PHY IDs:
         http://code.google.com/p/jujuutils/wiki/PhyIds

      [ firewire-phy-command & lsfirewirephy is from Clemens Ladisch's jujuutils
        project here http://code.google.com/p/jujuutils/ ]

2) Even though this FW323 is a OHCI 1.0 device, the PHY is probably 1394a, so you can
    configure the device as a 1394a device (even though the OHCI 1.1 spec says not to).
    Without your patch, if you disable the check at the beginning of
    configure_1394a_enhancements(), like so:

#if 0
	/* Check if the driver should configure link and PHY. */
	if (!(reg_read(ohci, OHCI1394_HCControlSet) &
	      OHCI1394_HCControl_programPhyEnable))
		return 0;
#endif

    then does the device probe successfully, or does it fail trying to read phy reg 2?

3) When the device does fail reading phy reg 4, is phy reg 5 readable and what is
    its value? Let me know if you'd like a debug patch for this experiment.

> I've tested that this allows firewire_ohci to always probe succesfully
> on the problematic machine I have here.  It also did not cause a
> regression on a machine with a
> "Texas Instruments XIO2200A IEEE-1394a-2000 Controller (PHY/Link) (rev 01)"
> but I have not yet tested it on other chips.  We may want to add a
> quirk to enable this functionality.
>
>
>   ohci.c |   44 ++++++++++++++++++++++++++++++--------------
>   ohci.h |    1 +
>   2 files changed, 31 insertions(+), 14 deletions(-)
>
> --- a/drivers/firewire/ohci.h	2013-01-03 15:00:38.000000000 -0500
> +++ b/drivers/firewire/ohci.h	2014-01-31 13:20:54.229821559 -0500
> @@ -69,6 +69,7 @@
>   #define   OHCI1394_PhyControl_ReadData(r)	(((r) & 0x00ff0000) >> 16)
>   #define   OHCI1394_PhyControl_Write(addr, data)	(((addr) << 8) | (data) | 0x00004000)
>   #define   OHCI1394_PhyControl_WritePending	0x00004000
> +#define   OHCI1394_PhyControl_Address(r)	((r>>8)&0xf)
>   #define OHCI1394_IsochronousCycleTimer        0x0F0
>   #define OHCI1394_AsReqFilterHiSet             0x100
>   #define OHCI1394_AsReqFilterHiClear           0x104
> --- a/drivers/firewire/ohci.c	2014-01-28 15:25:52.000000000 -0500
> +++ b/drivers/firewire/ohci.c	2014-01-31 13:24:46.116170551 -0500
> @@ -557,24 +557,40 @@ static int read_phy_reg(struct fw_ohci *
>   {
>   	u32 val;
>   	int i;
> +	int j;
>
> -	reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
> -	for (i = 0; i < 3 + 100; i++) {
> -		val = reg_read(ohci, OHCI1394_PhyControl);
> -		if (!~val)
> -			return -ENODEV; /* Card was ejected. */
> +	/*
> +	 * So far I've never seen a phy control register that needs more than two
> +	 * attempts to read it, plus one for paranoia.
> +	 */
> +	for (j = 0; j < 3; j++) {
> +		reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
> +		for (i = 0; i < 3 + 100; i++) {
> +			val = reg_read(ohci, OHCI1394_PhyControl);
> +			if (!~val)
> +				return -ENODEV; /* Card was ejected. */
>
> -		if (val & OHCI1394_PhyControl_ReadDone)
> -			return OHCI1394_PhyControl_ReadData(val);
> +			if (val & OHCI1394_PhyControl_ReadDone)
> +				return OHCI1394_PhyControl_ReadData(val);
>
> -		/*
> -		 * Try a few times without waiting.  Sleeping is necessary
> -		 * only when the link/PHY interface is busy.
> -		 */
> -		if (i >= 3)
> -			msleep(1);
> +			/*
> +			 * If the phy control register does not contain the address of the
> +			 * register we attempted to read, the chip and/or phy glitched and
> +			 * we have to reattempt the read.  This has been observed on a
> +			 * "FireWire (IEEE 1394): LSI Corporation FW322/323 [TrueFire] 1394a Controller (rev 70)"
> +			 * when there are no other devices on the FireWire bus.
> +			 */
> +			if (OHCI1394_PhyControl_Address(val) != addr)
> +				break;
> +			/*
> +			 * Try a few times without waiting.  Sleeping is necessary
> +			 * only when the link/PHY interface is busy.
> +			 */
> +			if (i >= 3)
> +				msleep(1);
> +		}
>   	}
> -	ohci_err(ohci, "failed to read phy reg %d\n", addr);
> +	ohci_err(ohci, "try #%d-%d: failed to read phy reg %d got %x\n", j, i, addr, val);
>   	dump_stack();
>
>   	return -EBUSY;



