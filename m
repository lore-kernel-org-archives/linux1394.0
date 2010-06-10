Message-ID: <4C1142C1.7020004@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 21:53:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 13/16] firewire: add CSR cmstr support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-14-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-14-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Implement the cmstr bit, which is required for cycle master capable
> nodes and tested for by the Base 1394 Test Suite.

Unconvincing argument.

> This bit allows the bus master to disable cycle start packets; there are
> bus master implementations that actually do this.

This OTOH is actually not such a bad idea,
http://marc.info/?l=linux1394-devel&m=109128028930225

[...]
> @@ -1413,6 +1415,12 @@ static void bus_reset_tasklet(unsigned long data)
>  	ohci->node_id = reg & (OHCI1394_NodeID_busNumber |
>  			       OHCI1394_NodeID_nodeNumber);
>  
> +	is_new_root = (reg & OHCI1394_NodeID_root) != 0;
> +	if (!(ohci->is_root && is_new_root))
> +		reg_write(ohci, OHCI1394_LinkControlSet,
> +			  OHCI1394_LinkControl_cycleMaster);
> +	ohci->is_root = is_new_root;
> +
>  	reg = reg_read(ohci, OHCI1394_SelfIDCount);
>  	if (reg & OHCI1394_SelfIDCount_selfIDError) {
>  		fw_notify("inconsistent self IDs\n");
> @@ -2013,6 +2021,16 @@ static u32 ohci_read_csr_reg(struct fw_card *card, int csr_offset)
>  	u32 value;
>  
>  	switch (csr_offset) {
> +	case CSR_STATE_CLEAR:
> +	case CSR_STATE_SET:
> +		/* the controller driver handles only the cmstr bit */
> +		if (ohci->is_root &&
> +		    (reg_read(ohci, OHCI1394_LinkControlSet) &
> +		     OHCI1394_LinkControl_cycleMaster))
> +			return CSR_STATE_BIT_CMSTR;
> +		else
> +			return 0;
> +
>  	case CSR_NODE_IDS:
>  		return reg_read(ohci, OHCI1394_NodeID) << 16;
>  
> @@ -2050,6 +2068,23 @@ static void ohci_write_csr_reg(struct fw_card *card, int csr_offset, u32 value)
>  	unsigned long flags;
>  
>  	switch (csr_offset) {
> +	case CSR_STATE_CLEAR:
> +		/* the controller driver handles only the cmstr bit */
> +		if ((value & CSR_STATE_BIT_CMSTR) && ohci->is_root) {
> +			reg_write(ohci, OHCI1394_LinkControlClear,
> +				  OHCI1394_LinkControl_cycleMaster);
> +			flush_writes(ohci);
> +		}
> +		break;
> +
> +	case CSR_STATE_SET:
> +		if ((value & CSR_STATE_BIT_CMSTR) && ohci->is_root) {
> +			reg_write(ohci, OHCI1394_LinkControlSet,
> +				  OHCI1394_LinkControl_cycleMaster);
> +			flush_writes(ohci);
> +		}
> +		break;

There are race conditions between any two of these four accesses of
ohci->is_root and LinkControlSet/Clear.

Is it worth it to serialize them with the ohci lock?
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



