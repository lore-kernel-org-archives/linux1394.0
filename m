Message-ID: <53173969.1070209@hurleysoftware.com>
Date: Wed, 05 Mar 2014 09:49:13 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: replace msleep(1) by usleep_range in
	read/write_phy_reg
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>	<20140302144403.35bd35bd@stein>
	<20140302163511.342b13da@stein>	<20140302163608.0e9bad78@stein>
	<20140302163711.5fb6b3c7@stein>
In-Reply-To: <20140302163711.5fb6b3c7@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

On 03/02/2014 10:37 AM, Stefan Richter wrote:
> msleep(1) will typically sleep a lot longer than expected,
> see Documentation/timers/timers-howto.txt.
>
> With usleep_range, we know what we will get.
> The range can be rather lax; precision is not required here.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>   drivers/firewire/ohci.c |    4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -566,50 +566,50 @@ static int read_phy_reg(struct fw_ohci *
>   	for (i = 0; i < 3 + 100; i++) {
>   		val = reg_read(ohci, OHCI1394_PhyControl);
>   		if (!~val)
>   			return -ENODEV; /* Card was ejected. */
>
>   		if (val & OHCI1394_PhyControl_ReadDone)
>   			return OHCI1394_PhyControl_ReadData(val);
>
>   		/*
>   		 * Try a few times without waiting.  Sleeping is necessary
>   		 * only when the link/PHY interface is busy.
>   		 */
>   		if (i >= 3)
> -			msleep(1);
> +			usleep_range(1000, 2000);

Basically same comments as with the change to the software_reset() loop;
ie., maybe this should be a time_before() conditional rather than a fixed
sleep timer.

>   	}
>   	ohci_err(ohci, "failed to read phy reg %d\n", addr);
>   	dump_stack();
>
>   	return -EBUSY;
>   }
>
>   static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
>   {
>   	int i;
>
>   	reg_write(ohci, OHCI1394_PhyControl,
>   		  OHCI1394_PhyControl_Write(addr, val));
>   	for (i = 0; i < 3 + 100; i++) {
>   		val = reg_read(ohci, OHCI1394_PhyControl);
>   		if (!~val)
>   			return -ENODEV; /* Card was ejected. */
>
>   		if (!(val & OHCI1394_PhyControl_WritePending))
>   			return 0;
>
>   		if (i >= 3)
> -			msleep(1);
> +			usleep_range(1000, 2000);
>   	}
>   	ohci_err(ohci, "failed to write phy reg %d, val %u\n", addr, val);
>   	dump_stack();
>
>   	return -EBUSY;
>   }
>
>   static int update_phy_reg(struct fw_ohci *ohci, int addr,
>   			  int clear_bits, int set_bits)
>   {
>   	int ret = read_phy_reg(ohci, addr);
>   	if (ret < 0)
>   		return ret;

Regards,
Peter Hurley




