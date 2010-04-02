Message-ID: <4BB5D3A4.7060409@s5r6.in-berlin.de>
Date: Fri, 02 Apr 2010 13:23:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: ohci: enable 1394a enhancements
References: <4BB4B0BF.7070806@ladisch.de>
In-Reply-To: <4BB4B0BF.7070806@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The OHCI spec says that, if the programPhyEnable bit is set, the driver
> is responsible for configuring the IEEE1394a enhancements within the PHY
> and the link consistently.  So do this.

OK --- I see that this is not just about some options, but we actually
missed a corner case where the driver actually must do this, according
to the spec.  Also, it is somewhat reassuring that the spec is
consistent in this regard in OHCI 1.0, 1.1, and a 1.2 draft.

BTW, the VIA VT6306 and 6307 data sheets say that HCControl bits 31...20
 (among them programPhyEnable) are reserved and read 0.  If this matches
reality, then we have one common family of controllers less to worry about.

But there is also some potentially bad news, see below.

> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core.h |    4 ++
>  drivers/firewire/ohci.h |    2 -
>  drivers/firewire/ohci.c |   76 +++++++++++++++++++++++++++++++++++++++-
>  3 files changed, 80 insertions(+), 2 deletions(-)
> 
> --- a/drivers/firewire/core.h
> +++ b/drivers/firewire/core.h
> @@ -27,8 +27,12 @@ struct fw_packet;
>  #define PHY_LINK_ACTIVE		0x80
>  #define PHY_CONTENDER		0x40
>  #define PHY_BUS_RESET		0x40
> +#define PHY_EXTENDED_REGISTERS	0xe0
>  #define PHY_BUS_SHORT_RESET	0x40
>  #define PHY_INT_STATUS_BITS	0x3c
> +#define PHY_ENABLE_ACCEL	0x02
> +#define PHY_ENABLE_MULTI	0x01
> +#define PHY_PAGE_SELECT		0xe0
>  
>  #define BANDWIDTH_AVAILABLE_INITIAL	4915
>  #define BROADCAST_CHANNEL_INITIAL	(1 << 31 | 31)
> --- a/drivers/firewire/ohci.h
> +++ b/drivers/firewire/ohci.h
> @@ -67,7 +67,7 @@
>  #define   OHCI1394_PhyControl_ReadDone		0x80000000
>  #define   OHCI1394_PhyControl_ReadData(r)	(((r) & 0x00ff0000) >> 16)
>  #define   OHCI1394_PhyControl_Write(addr, data)	(((addr) << 8) | (data) | 0x00004000)
> -#define   OHCI1394_PhyControl_WriteDone		0x00004000
> +#define   OHCI1394_PhyControl_WritePending	0x00004000

Right, this constant was misnamed.

Oh, and this already tricked me in one of my attempts to get ALi M52xx
working:  https://bugzilla.kernel.org/show_bug.cgi?id=10935#c6
I got the wait flag backwards even though I used ohci1394.c for reference.

>  #define OHCI1394_IsochronousCycleTimer        0x0F0
>  #define OHCI1394_AsReqFilterHiSet             0x100
>  #define OHCI1394_AsReqFilterHiClear           0x104
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -504,6 +504,27 @@ static int ohci_update_phy_reg(struct fw
>  	return 0;
>  }
>  
> +static int ohci_read_paged_phy_reg(struct fw_card *card,
> +				   int page, int addr, u32 *value)
> +{

The ohci_ prefix in the name isn't really necessary; the prefix is so
far (almost) only used in functions which are fw_card_driver hooks.
There are two exceptions which are my fault; I'll send a cleanup in a
minute.

> +	struct fw_ohci *ohci = fw_ohci(card);
> +	u32 reg;
> +	int err;
> +
> +	err = ohci_update_phy_reg(card, 7, PHY_PAGE_SELECT, page << 5);
> +	if (err < 0)
> +		return err;

The lines from here...

> +	flush_writes(ohci);
> +	msleep(2);
> +	reg = reg_read(ohci, OHCI1394_PhyControl);
> +	if ((reg & OHCI1394_PhyControl_WritePending) != 0) {
> +		fw_error("failed to write phy reg bits\n");
> +		return -EBUSY;
> +	}

...to here should rather be replaced by a wait loop within
ohci_update_phy_reg --- like in my failed attempt in the bugzilla item,
though with correct interpretation of the wrReg (alias pending) bit. :-)

I think I will retry my potential ALi M52xx fix.  If that works, I'll
rebase your patch to rely on blocking behaviour of ohci_update_phy_reg;
if not, I will rewrite the ohci_update_phy_reg blocking as a follow-on
to your "enable 1394a enhancements".

> +
> +	return ohci_read_phy_reg(card, addr, value);
> +}
> +
>  static int ar_context_add_page(struct ar_context *ctx)
>  {
>  	struct device *dev = ctx->ohci->card.device;
> @@ -1511,13 +1532,62 @@ static void copy_config_rom(__be32 *dest
>  		memset(&dest[length], 0, CONFIG_ROM_SIZE - size);
>  }
>  
> +static int ohci_configure_1394a_enhancements(struct fw_ohci *ohci)
> +{

Perhaps better named configure_1394a_phy_enhancements().

> +	bool enable_1394a;
> +	u32 reg, phy_compliance;
> +	int clear, set, offset;
> +
> +	/* Check if the driver should configure link and PHY. */
> +	if (!(reg_read(ohci, OHCI1394_HCControlSet) &
> +	      OHCI1394_HCControl_programPhyEnable))
> +		return 0;
> +
> +	/* Paranoia: check whether the PHY supports 1394a, too. */
> +	enable_1394a = false;
> +	if (ohci_read_phy_reg(&ohci->card, 2, &reg) < 0)
> +		return -EIO;
> +	if ((reg & PHY_EXTENDED_REGISTERS) == PHY_EXTENDED_REGISTERS) {
> +		if (ohci_read_paged_phy_reg(&ohci->card, 1, 8,
> +					    &phy_compliance) < 0)
> +			return -EIO;
> +		if (phy_compliance >= 1)
> +			enable_1394a = true;
> +	}
> +
> +	/* Configure PHY and link consistently. */
> +	if (enable_1394a) {
> +		clear = 0;
> +		set = PHY_ENABLE_ACCEL | PHY_ENABLE_MULTI;
> +	} else {
> +		clear = PHY_ENABLE_ACCEL | PHY_ENABLE_MULTI;
> +		set = 0;
> +	}
> +	if (ohci_update_phy_reg(&ohci->card, 5, clear, set) < 0)
> +		return -EIO;
> +	flush_writes(ohci);
> +	msleep(2);

[As noted above, ohci_update_phy_reg() itself should block until the
link managed to send the request to the PHY.]

> +
> +	if (enable_1394a)
> +		offset = OHCI1394_HCControlSet;
> +	else
> +		offset = OHCI1394_HCControlClear;
> +	reg_write(ohci, offset, OHCI1394_HCControl_aPhyEnhanceEnable);
> +
> +	/* Clean up: configuration has been taken care of. */
> +	reg_write(ohci, OHCI1394_HCControlClear,
> +		  OHCI1394_HCControl_programPhyEnable);
> +
> +	return 0;
> +}

Now the potentially bad news:  Whereas these two reg_write()s are
correct according to OHCI, which among else says "Generic software
can only modify [aPhyEnhanceEnable] when the programPhyEnable bit is 1
and the linkEnable bit is 0".  Several Texas Instruments manuals say
instead:  "When bits 23 (programPhyEnable) and 17 (linkEnable) are 1,
the OHCI driver can set [aPhyEnhanceEnable] to 1 to use all IEEE
1394a-2000 enhancements".

The OHCI way makes sense, the way according to the TI manuals not so
much.  Either the manuals are wrong, or we have to indeed defer the two
writes until after linkEnable was switched on.

I guess we should just do it the OHCI way unless we see anything go
wrong on a TI chip as we proceed to test this or after it was released.

> +
>  static int ohci_enable(struct fw_card *card,
>  		       const __be32 *config_rom, size_t length)
>  {
>  	struct fw_ohci *ohci = fw_ohci(card);
>  	struct pci_dev *dev = to_pci_dev(card->device);
>  	u32 lps;
> -	int i;
> +	int i, err;
>  
>  	if (software_reset(ohci)) {
>  		fw_error("Failed to reset ohci card.\n");
> @@ -1581,6 +1651,10 @@ static int ohci_enable(struct fw_card *c
>  	if (param_debug & OHCI_PARAM_DEBUG_BUSRESETS)
>  		reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_busReset);
>  
> +	err = ohci_configure_1394a_enhancements(ohci);
> +	if (err < 0)
> +		return err;
> +
>  	/* Activate link_on bit and contender bit in our self ID packets.*/
>  	if (ohci_update_phy_reg(card, 4, 0,
>  				PHY_LINK_ACTIVE | PHY_CONTENDER) < 0)

Does a failure in ohci_configure_1394a_enhancements() really warrant to
fail pci_probe (or, less likely, pci_resume)?  This routine seems more
like something which we should just log a failure warning for and
attempt to proceed.
-- 
Stefan Richter
-=====-==-=- -=-- ---=-
http://arcgraph.de/sr/



