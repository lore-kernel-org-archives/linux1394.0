Date: Tue, 26 Mar 2013 21:14:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: WARN() for PHY regs read/write failures
Message-ID: <20130326211456.269dc75d@stein>
In-Reply-To: <1364313248-3701-3-git-send-email-peter@hurleysoftware.com>
References: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
	<1364313248-3701-3-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 26 Peter Hurley wrote:
> The stack trace provided with WARN() is an invaluable tool in
> determining the basis and cause of PHY regs read/write failures.
> 
> Use the printk format version to provide diagnostic information.
> 
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>

Do we want all the rest that WARN does?  It taints the kernel --- although
at a rather harmless level which for example does not switch off lockdep.
And its general use is to inform users that a kernel bug happened, which
may or may not be the case with the remaining occurrences of phy reg
access timeouts.

How about you just add the addr and val printouts to the current printks,
and then a plain dump_stack()?

> ---
>  drivers/firewire/ohci.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index 6001bbe..7734f50 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -57,6 +57,9 @@
>  #define ohci_info(ohci, f, args...)	dev_info(ohci->card.device, f, ##args)
>  #define ohci_notice(ohci, f, args...)	dev_notice(ohci->card.device, f, ##args)
>  #define ohci_err(ohci, f, args...)	dev_err(ohci->card.device, f, ##args)
> +#define ohci_WARN(ohci, cond, f, args...)				       \
> +		WARN(cond, "%s %s:" f, dev_driver_string(ohci->card.device),   \
> +		     dev_name(ohci->card.device), ##args)

I don't like a macro being introduced for that purpose.

>  
>  
>  #define DESCRIPTOR_OUTPUT_MORE		0
> @@ -558,7 +561,7 @@ static int read_phy_reg(struct fw_ohci *ohci, int addr)
>  		if (i >= 3)
>  			msleep(1);
>  	}
> -	ohci_err(ohci, "failed to read phy reg\n");
> +	ohci_WARN(ohci, 1, "failed to read phy reg %d\n", addr);
>  
>  	return -EBUSY;
>  }
> @@ -580,7 +583,7 @@ static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
>  		if (i >= 3)
>  			msleep(1);
>  	}
> -	ohci_err(ohci, "failed to write phy reg\n");
> +	ohci_WARN(ohci, 1, "failed to write phy reg %d, val %u\n", addr, val);
>  
>  	return -EBUSY;
>  }



-- 
Stefan Richter
-=====-===-= --== ==-=-
http://arcgraph.de/sr/



