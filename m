Subject: Re: Fw: [Bugme-new] [Bug 4004] New: kernel can't detect ipod
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050112233239.GC25389@conscoop.ottawa.on.ca>
References: <20050111170416.GB17120@conscoop.ottawa.on.ca>
	 <de010f22fa2cfa780aadb17d78adeb8a@localhost>
	 <20050112220546.GA25389@conscoop.ottawa.on.ca>
	 <20050112233239.GC25389@conscoop.ottawa.on.ca>
Message-Id: <1105677331.7830.66.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 13 20:38:02 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

What is the conclusion on this?
I have committed a number of patches tonight that I am fairly confident
are safe and correct. Do you want to wait and test the stability after
the already committed patches before committing this one? Or, Stefan, do
you want to be the second signer on this one, I can commit it, and then
we can get the original bug reporter to test it?

On Wed, 2005-01-12 at 18:32 -0500, Jody McIntyre wrote:
> Use this patch instead.  The previous patches had a & that should have
> been a |.
> 
> 
> Adds a disable_irm option to ieee1394.ko which disables all Isochronous
> Resource Manager functionality, useful to work around certain problems,
> e.g. iPod detection.
> 
> Tested with ohci1394 and pcilynx with a 1394a-2000 compliant PHY.   I don't
> have a pcilynx card with an older PHY but I expect the patch will work.
> 
> Signed-off-by: Jody McIntyre <linux1394@modernduck.com>
> 
> Index: linux/drivers/ieee1394/pcilynx.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/pcilynx.c	2005-01-12 18:25:52.000000000 -0500
> +++ linux/drivers/ieee1394/pcilynx.c	2005-01-12 18:25:53.000000000 -0500
> @@ -384,7 +384,8 @@ static quadlet_t generate_own_selfid(str
>          lsid = 0x80400000 | ((phyreg[0] & 0xfc) << 22);
>          lsid |= (phyreg[1] & 0x3f) << 16; /* gap count */
>          lsid |= (phyreg[2] & 0xc0) << 8; /* max speed */
> -        lsid |= (phyreg[6] & 0x01) << 11; /* contender (phy dependent) */
> +	if (!hpsb_disable_irm)
> +		lsid |= (phyreg[6] & 0x01) << 11; /* contender (phy dependent) */
>          /* lsid |= 1 << 11; *//* set contender (hack) */
>          lsid |= (phyreg[6] & 0x10) >> 3; /* initiated reset */
>  
> @@ -1779,21 +1780,27 @@ static int __devinit add_card(struct pci
>                    | LINK_CONTROL_TX_ASYNC_EN | LINK_CONTROL_RX_ASYNC_EN
>                    | LINK_CONTROL_RESET_TX    | LINK_CONTROL_RESET_RX);
>  
> -        if (!lynx->phyic.reg_1394a) {
> -                /* attempt to enable contender bit -FIXME- would this work
> -                 * elsewhere? */
> -                reg_set_bits(lynx, GPIO_CTRL_A, 0x1);
> -                reg_write(lynx, GPIO_DATA_BASE + 0x3c, 0x1);
> -        } else {
> -                /* set the contender and LCtrl bit in the extended PHY register
> -                 * set. (Should check that bis 0,1,2 (=0xE0) is set
> -                 * in register 2?)
> -                 */
> -                i = get_phy_reg(lynx, 4);
> -                if (i != -1) set_phy_reg(lynx, 4, i | 0xc0);
> -        }
> -
> -
> +	if (!lynx->phyic.reg_1394a) {
> +		if (!hpsb_disable_irm) {
> +			/* attempt to enable contender bit -FIXME- would this
> +			 * work elsewhere? */
> +			reg_set_bits(lynx, GPIO_CTRL_A, 0x1);
> +			reg_write(lynx, GPIO_DATA_BASE + 0x3c, 0x1);
> +		}
> +	} else {
> +		/* set the contender (if appropriate) and LCtrl bit in the
> +		 * extended PHY register set. (Should check that PHY_02_EXTENDED
> +		 * is set in register 2?)
> +		 */
> +		i = get_phy_reg(lynx, 4);
> +		i |= PHY_04_LCTRL;
> +		if (hpsb_disable_irm)
> +			i &= !PHY_04_CONTENDER;
> +		else
> +			i |= PHY_04_CONTENDER;
> +		if (i != -1) set_phy_reg(lynx, 4, i);
> +	}
> +	
>          if (!skip_eeprom)
>          {
>                  i2c_adapter = bit_ops;
> Index: linux/drivers/ieee1394/nodemgr.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/nodemgr.c	2005-01-12 18:25:52.000000000 -0500
> +++ linux/drivers/ieee1394/nodemgr.c	2005-01-12 18:25:53.000000000 -0500
> @@ -24,6 +24,7 @@
>  
>  #include "ieee1394_types.h"
>  #include "ieee1394.h"
> +#include "ieee1394_core.h"
>  #include "hosts.h"
>  #include "ieee1394_transactions.h"
>  #include "highlevel.h"
> @@ -1443,7 +1444,7 @@ static int nodemgr_check_irm_capability(
>  	quadlet_t bc;
>  	int status;
>  
> -	if (host->is_irm)
> +	if (hpsb_disable_irm || host->is_irm)
>  		return 1;
>  
>  	status = hpsb_read(host, LOCAL_BUS | (host->irm_id),
> Index: linux/drivers/ieee1394/ohci1394.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/ohci1394.c	2005-01-12 18:25:52.000000000 -0500
> +++ linux/drivers/ieee1394/ohci1394.c	2005-01-12 18:26:03.000000000 -0500
> @@ -482,7 +482,9 @@ static void ohci_initialize(struct ti_oh
>  
>  	/* Put some defaults to these undefined bus options */
>  	buf = reg_read(ohci, OHCI1394_BusOptions);
> -	buf |=  0xE0000000; /* Enable IRMC, CMC and ISC */
> +	buf |=  0x60000000; /* Enable CMC and ISC */
> +	if (!hpsb_disable_irm)
> +		buf |=  0x80000000; /* Enable IRMC */
>  	buf &= ~0x00ff0000; /* XXX: Set cyc_clk_acc to zero for now */
>  	buf &= ~0x18000000; /* Disable PMC and BMC */
>  	reg_write(ohci, OHCI1394_BusOptions, buf);
> @@ -497,10 +499,12 @@ static void ohci_initialize(struct ti_oh
>  	reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);
>  
>  	/* Enable cycle timer and cycle master and set the IRM
> -	 * contender bit in our self ID packets. */
> -	reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_CycleTimerEnable |
> +	 * contender bit in our self ID packets if appropriate. */
> +	reg_write(ohci, OHCI1394_LinkControlSet,
> +		  OHCI1394_LinkControl_CycleTimerEnable |
>  		  OHCI1394_LinkControl_CycleMaster);
> -	set_phy_reg_mask(ohci, 4, 0xc0);
> +	set_phy_reg_mask(ohci, 4, PHY_04_LCTRL |
> +			 (hpsb_disable_irm ? 0 : PHY_04_CONTENDER));
>  
>  	/* Set up self-id dma buffer */
>  	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->selfid_buf_bus);
> Index: linux/drivers/ieee1394/ieee1394.h
> ===================================================================
> --- linux.orig/drivers/ieee1394/ieee1394.h	2005-01-12 18:25:52.000000000 -0500
> +++ linux/drivers/ieee1394/ieee1394.h	2005-01-12 18:25:53.000000000 -0500
> @@ -77,6 +77,30 @@ extern const char *hpsb_speedto_str[];
>  #define SELFID_PORT_NONE         0x0
>  
> 
> +/* 1394a PHY bitmasks */
> +#define PHY_00_PHYSICAL_ID       0xFC
> +#define PHY_00_R                 0x02 /* Root */
> +#define PHY_00_PS                0x01 /* Power Status*/
> +#define PHY_01_RHB               0x80 /* Root Hold-Off */
> +#define PHY_01_IBR               0x80 /* Initiate Bus Reset */
> +#define PHY_01_GAP_COUNT         0x3F
> +#define PHY_02_EXTENDED          0xE0 /* 0x7 for 1394a-compliant PHY */
> +#define PHY_02_TOTAL_PORTS       0x1F
> +#define PHY_03_MAX_SPEED         0xE0
> +#define PHY_03_DELAY             0x0F
> +#define PHY_04_LCTRL             0x80 /* Link Active Report Control */
> +#define PHY_04_CONTENDER         0x40
> +#define PHY_04_JITTER            0x38
> +#define PHY_04_PWR_CLASS         0x07 /* Power Class */
> +#define PHY_05_WATCHDOG          0x80
> +#define PHY_05_ISBR              0x40 /* Initiate Short Bus Reset */
> +#define PHY_05_LOOP              0x20 /* Loop Detect */
> +#define PHY_05_PWR_FAIL          0x10 /* Cable Power Failure Detect */
> +#define PHY_05_TIMEOUT           0x08 /* Arbitration State Machine Timeout */
> +#define PHY_05_PORT_EVENT        0x04 /* Port Event Detect */
> +#define PHY_05_ENAB_ACCEL        0x02 /* Enable Arbitration Acceleration */
> +#define PHY_05_ENAB_MULTI        0x01 /* Ena. Multispeed Packet Concatenation */
> +
>  #include <asm/byteorder.h>
>  
>  #ifdef __BIG_ENDIAN_BITFIELD
> Index: linux/drivers/ieee1394/ieee1394_core.h
> ===================================================================
> --- linux.orig/drivers/ieee1394/ieee1394_core.h	2005-01-12 18:25:52.000000000 -0500
> +++ linux/drivers/ieee1394/ieee1394_core.h	2005-01-12 18:25:53.000000000 -0500
> @@ -218,6 +218,7 @@ static inline unsigned char ieee1394_fil
>  	return file->f_dentry->d_inode->i_cindex;
>  }
>  
> +extern int hpsb_disable_irm;
>  
>  /* Our sysfs bus entry */
>  extern struct bus_type ieee1394_bus_type;
> Index: linux/drivers/ieee1394/ieee1394_core.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/ieee1394_core.c	2005-01-12 18:25:52.000000000 -0500
> +++ linux/drivers/ieee1394/ieee1394_core.c	2005-01-12 18:25:53.000000000 -0500
> @@ -56,6 +56,12 @@ static int disable_nodemgr = 0;
>  module_param(disable_nodemgr, int, 0444);
>  MODULE_PARM_DESC(disable_nodemgr, "Disable nodemgr functionality.");
>  
> +/* Disable Isochronous Resource Manager functionality */
> +int hpsb_disable_irm = 0;
> +module_param_named(disable_irm, hpsb_disable_irm, bool, 0);
> +MODULE_PARM_DESC(disable_irm,
> +		 "Disable Isochronous Resource Manager functionality.");
> +
>  /* We are GPL, so treat us special */
>  MODULE_LICENSE("GPL");
>  
> @@ -1128,10 +1134,19 @@ static int __init ieee1394_init(void)
>  	}
>  
>  	if (disable_nodemgr) {
> -		HPSB_INFO("nodemgr functionality disabled");
> +		HPSB_INFO("nodemgr and IRM functionality disabled");
> +		/* We shouldn't contend for IRM with nodemgr disabled, since
> +		   nodemgr implements functionality required of ieee1394a-2000
> +		   IRMs */
> +		hpsb_disable_irm = 1;
> +                      
>  		return 0;
>  	}
>  
> +	if (hpsb_disable_irm) {
> +		HPSB_INFO("IRM functionality disabled");
> +	}
> +
>  	ret = init_ieee1394_nodemgr();
>  	if (ret < 0) {
>  		HPSB_INFO("init nodemgr failed");
> @@ -1218,6 +1233,7 @@ EXPORT_SYMBOL(hpsb_selfid_received);
>  EXPORT_SYMBOL(hpsb_selfid_complete);
>  EXPORT_SYMBOL(hpsb_packet_sent);
>  EXPORT_SYMBOL(hpsb_packet_received);
> +EXPORT_SYMBOL_GPL(hpsb_disable_irm);
>  
>  /** ieee1394_transactions.c **/
>  EXPORT_SYMBOL(hpsb_get_tlabel);
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by: Beat the post-holiday blues
> Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
> It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




